FROM alpine:3.19
RUN apk update && apk add --no-cache openssh-server bash curl
RUN mkdir /var/run/sshd && ssh-keygen -A
RUN sed -i 's/#AllowTcpForwarding yes/AllowTcpForwarding yes/g' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/g' /etc/ssh/sshd_config
RUN adduser -D -s /bin/bash Radwan && echo "Radwan:Mo7a" | chpasswd
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8080
CMD ["/bin/bash", "/start.sh"]
