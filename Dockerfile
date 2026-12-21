# Imagen base: servidor web Nginx ligero
FROM nginx:alpine

# Identificación del proyecto
LABEL maintainer="Elias Bracho"
LABEL description="Portal web AgendaTurnos - Proyecto DevOps 8"

# Eliminar contenido predeterminado de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar los archivos de la aplicación al servidor web
COPY src/ /usr/share/nginx/html/

COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Documentar el puerto utilizado por Nginx
EXPOSE 80

# Mantener Nginx ejecutándose en primer plano
CMD ["nginx", "-g", "daemon off;"]
