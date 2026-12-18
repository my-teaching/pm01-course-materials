import express from 'express';
import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { randomBytes, randomUUID } from 'node:crypto';
import { fileURLToPath } from 'node:url';

const app = express();
const users = new Map();
// После остановки процесса исчезают учебные записи и ключ этой демонстрации.
const key = randomBytes(32);
const issuer = 'classroom-login';
const audience = 'classroom-profile';
app.use(express.json({limit: '4kb'}));
app.use((_req, res, next) => { res.set('Cache-Control', 'no-store'); next(); });
app.get('/', (_req, res) => res.sendFile(fileURLToPath(new URL('index.html', import.meta.url))));
app.post('/register', async (req, res) => {
  const {username, password} = req.body ?? {};
  if (typeof username !== 'string' || !username.trim() ||
      typeof password !== 'string' || !password || Buffer.byteLength(password) > 72)
    return res.status(400).json({message: 'Введите учебное имя и пароль до 72 байт.'});
  const hash = await bcrypt.hash(password, 10);
  if (users.has(username)) return res.status(409).json({message: 'Имя уже занято.'});
  users.set(username, {id: randomUUID(), hash});
  res.status(201).json({message: 'Запись создана. Теперь выполните вход.'});
});
app.post('/login', async (req, res) => {
  const {username, password} = req.body ?? {};
  const user = users.get(username);
  if (!user || typeof password !== 'string' || !(await bcrypt.compare(password, user.hash)))
    return res.status(401).json({message: 'Проверьте учебное имя и пароль.'});
  const token = jwt.sign({}, key, {algorithm: 'HS256', subject: user.id,
    issuer, audience, expiresIn: '15m'});
  res.json({token});
});
app.get('/profile', (req, res) => {
  const token = req.get('Authorization')?.match(/^Bearer (\S+)$/)?.[1];
  try {
    const claims = jwt.verify(token, key, {algorithms: ['HS256'], issuer, audience});
    res.json({message: 'Профиль открыт', sub: claims.sub});
  } catch {
    res.status(401).json({message: 'Для профиля нужен действующий учебный токен.'});
  }
});
app.listen(3000, '127.0.0.1', () => console.log('Откройте http://127.0.0.1:3000'));
