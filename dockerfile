# Usa la imagen oficial de Node.js versión 20 con Alpine
FROM node:20-alpine

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia los archivos de dependencias primero
COPY package*.json ./

# Instala las dependencias de producción
RUN npm install --production

# Copia el resto del código fuente
COPY . .

# Expone el puerto donde corre la aplicación
EXPOSE 3000

# Comando para iniciar la aplicación
CMD ["node", "server.js"]