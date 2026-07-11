#!/bin/bash

# تحميل أداة wstunnel
curl -L -o /usr/local/bin/wstunnel https://github.com/erebe/wstunnel/releases/download/v1.0/wstunnel_linux_amd64
chmod +x /usr/local/bin/wstunnel

# تشغيل سيرفر الـ SSH في الخلفية
/usr/sbin/sshd

# تشغيل الـ WebSocket والاقتران بالمنفذ المتغير لغوغل كلاود $PORT
wstunnel -server ws://0.0.0.0:$PORT -restrictTo=127.0.0.1:22

