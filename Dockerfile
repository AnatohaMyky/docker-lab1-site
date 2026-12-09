FROM nginx:alpine

LABEL maintainer="Anatolii Mykytiuk"
LABEL description="Custom static website imge about Fedora Linux (Lab 2)"

RUN rm -rf /usr/share/nginx/html/*

COPY index.html editions.html history.html style.css /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]