#!/usr/bin/env python3
"""Синтетический учебный PCAP: не захватывает сеть и не содержит реальных данных."""
from pathlib import Path
import socket, struct

def checksum(data):
    if len(data) % 2: data += b"\0"
    n = sum(struct.unpack("!" + "H" * (len(data)//2), data))
    while n >> 16: n = (n & 0xffff) + (n >> 16)
    return (~n) & 0xffff

client, server = socket.inet_aton('192.0.2.10'), socket.inet_aton('192.0.2.20')
cm, sm = bytes.fromhex('02000000000a'), bytes.fromhex('020000000014')
request=b'GET /demo HTTP/1.1\r\nHost: 192.0.2.20\r\nConnection: close\r\n\r\n'
response=b'HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\nContent-Length: 6\r\nConnection: close\r\n\r\nHello\n'
cseq,sseq=1001,5001
rows=[(True,1000,0,0x02,b''),(False,5000,1001,0x12,b''),(True,cseq,sseq,0x10,b''),(True,cseq,sseq,0x18,request),(False,sseq,cseq+len(request),0x10,b''),(False,sseq,cseq+len(request),0x18,response),(True,cseq+len(request),sseq+len(response),0x10,b''),(False,sseq+len(response),cseq+len(request),0x11,b''),(True,cseq+len(request),sseq+len(response)+1,0x11,b''),(False,sseq+len(response)+1,cseq+len(request)+1,0x10,b'')]
with Path(__file__).with_name('http-demo.pcap').open('wb') as f:
    f.write(struct.pack('<IHHIIII',0xa1b2c3d4,2,4,0,0,65535,1))
    for i,(direction,seq,ack,flags,payload) in enumerate(rows):
        src,dst=(client,server) if direction else (server,client)
        macs,macd=(cm,sm) if direction else (sm,cm)
        sport,dport=(51000,80) if direction else (80,51000)
        tcp=struct.pack('!HHIIBBHHH',sport,dport,seq,ack,0x50,flags,8192,0,0)
        tcheck=checksum(src+dst+struct.pack('!BBH',0,6,len(tcp)+len(payload))+tcp+payload)
        tcp=tcp[:16]+struct.pack('!H',tcheck)+tcp[18:]
        ip=struct.pack('!BBHHHBBH4s4s',0x45,0,20+len(tcp)+len(payload),i+1,0x4000,64,6,0,src,dst)
        ip=ip[:10]+struct.pack('!H',checksum(ip))+ip[12:]
        frame=macd+macs+b'\x08\x00'+ip+tcp+payload
        f.write(struct.pack('<IIII',1700000000,i*100000,len(frame),len(frame)));f.write(frame)
