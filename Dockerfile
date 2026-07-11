here# استخدام نظام Alpine الخفيف جداً والسريع
FROM alpine:3.18

# تثبيت OpenSSH والـ bash وأدوات النظام
RUN apk update && apk add --no-cache openssh-server bash curl

# توليد مفاتيح تشغيل الـ SSH وإعداد المجلدات
RUN mkdir /var/run/sshd && ssh-keygen -A

# السماح للـ SSH بتمرير النفق والبيانات (Tunneling)
RUN sed -i 's/#AllowTcpForwarding yes/AllowTcpForwarding yes/g' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/g' /etc/ssh/sshd_config

# إنشاء حساب الاتصال: المستخدم Radwan وكلمة المرور Mo7a
RUN adduser -D -s /bin/bash Radwan && echo "Radwan:Mo7a" | chpasswd

# نسخ ملف تشغيل السيرفر المزدوج (الذي سننشئه في الخطوة القادمة)
COPY start.sh /start.sh
RUN chmod +x /start.sh

# فتح المنفذ الافتراضي للمنصة
EXPOSE 8080

# تشغيل السيرفر عبر الاسكريبت الخاص بنا
CMD ["/bin/bash", "/start.sh"]
