# Imagen base liviana de Nginx
FROM nginx:alpine

# Copia el sitio estático al directorio público de Nginx
COPY src/ /usr/share/nginx/html/

EXPOSE 80

# Comprueba periódicamente que la ruta de verificación responde
HEALTHCHECK --interval=15s --timeout=3s --retries=3 \
  CMD wget -qO- http://127.0.0.1/verificacion.html | grep -q "SERVICIO_OK" || exit 1