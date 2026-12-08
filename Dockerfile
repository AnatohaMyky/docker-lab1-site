# Базовий легковаговий образ вебсервера Nginx на базі Alpine Linux
FROM nginx:alpine

# Метадані власного образу
LABEL maintainer="Anatolii Mykytiuk"
LABEL description="Custom static website image about Fedora Linux (Lab 2)"

# Видалення стандартної сторінки привітання Nginx
RUN rm -rf /usr/share/nginx/html/*

# Копіювання файлів вебсайту у кореневу директорію вебсервера
COPY index.html editions.html history.html style.css /usr/share/nginx/html/

# Документування мережевого порту контейнера
EXPOSE 80

# Запуск вебсервера Nginx на передньому плані
CMD ["nginx", "-g", "daemon off;"]