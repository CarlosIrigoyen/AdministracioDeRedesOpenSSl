FROM alpine:3.18

RUN apk add --no-cache openssl nginx

WORKDIR /root/ca
RUN mkdir -p certs crl newcerts private csr && \
    chmod 700 private && \
    touch index.txt && \
    echo 1000 > serial

# ✅ CREAR DIRECTORIO Y COPIAR HTML
RUN mkdir -p /usr/share/nginx/html
COPY html/ /usr/share/nginx/html/

COPY openssl.cnf /root/ca/openssl.cnf
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY init.sh /root/init.sh
RUN chmod +x /root/init.sh

EXPOSE 8443
CMD ["/root/init.sh"]