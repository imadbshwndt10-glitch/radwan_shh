here#!/bin/bash

# تحميل أداة wstunnel لتحويل الـ SSH إلى WebSocket
curl -L -o /usr/local/bin/wstunnel https://github.com/erebe/wstunnel/releases/download/v1.0/wstunnel_linux_amd64
chmod +x /usr/local/bin/wstunnel

# تشغيل سيرفر الـ SSH في الخلفية
/usr/sbin/sshd

# تشغيل أداة تحويل المنفذ وتحويل الترافيك إلى ويب على منفذ 8080
wstunnel -server ws://0.0.0.0:8080 -restrictTo=127.0.0.1:22
