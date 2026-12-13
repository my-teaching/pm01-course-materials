// Небольшой API без Express и базы. Данные живут в памяти.
import http from 'node:http';

const tickets = [];
let nextId = 1;

function send(res, status, value) {
  res.writeHead(status, {'Content-Type': 'application/json; charset=utf-8'});
  res.end(JSON.stringify(value));
}

async function json(req) {
  let body = '';
  for await (const chunk of req) {
    body += chunk;
    if (Buffer.byteLength(body, 'utf8') > 8192) {
      const error = new Error('Слишком большое тело');
      error.status = 413;
      throw error;
    }
  }
  try { return JSON.parse(body); }
  catch { const error = new Error('Неверный JSON'); error.status = 400; throw error; }
}

const server = http.createServer(async (req, res) => {
  const path = new URL(req.url ?? '/', 'http://localhost').pathname;
  try {
    if (req.method === 'GET' && path === '/api/health') {
      return send(res, 200, {status: 'ok', note: 'Демонстрационное API без БД'});
    }
    if (req.method === 'GET' && path === '/api/tickets') {
      return send(res, 200, {count: tickets.length, tickets});
    }
    if (req.method === 'POST' && path === '/api/tickets') {
      if (!req.headers['content-type']?.includes('application/json')) {
        return send(res, 415, {error: 'Ожидается application/json'});
      }
      const body = await json(req);
      if (typeof body !== 'object' || body === null || Array.isArray(body) ||
          typeof body.title !== 'string' || body.title.trim().length < 5 || body.title.trim().length > 120 ||
          typeof body.unit_code !== 'string' || !/^(TS-1[1-5]|LT-2[1-5]|SP-3[1-5])$/.test(body.unit_code)) {
        return send(res, 400, {error: 'Нужны title и допустимый unit_code'});
      }
      const ticket = {id: nextId++, title: body.title.trim(), unit_code: body.unit_code, status: 'open'};
      // GET читает этот же массив. После остановки процесса его содержимое исчезнет.
      tickets.push(ticket);
      return send(res, 201, {ticket});
    }
    send(res, 404, {error: 'Маршрут не найден'});
  } catch (error) {
    send(res, error.status ?? 500, {error: error.status ? error.message : 'Ошибка сервера'});
  }
});

// Только localhost: это демонстрация, а не публичный API.
server.listen(3001, '127.0.0.1', () => console.log('Демо API: http://127.0.0.1:3001'));
