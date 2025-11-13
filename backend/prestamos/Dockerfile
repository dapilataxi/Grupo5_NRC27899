FROM node:18-alpine

RUN apk add --no-cache python3 make g++ bash

WORKDIR /app

# Copiar solo package.json primero
COPY package*.json ./

# Eliminar y limpiar cualquier dependencia previa
RUN rm -rf node_modules yarn.lock package-lock.json .npmrc && find . -name "*.node" -delete

# Instalar dependencias desde cero en el contenedor (fuerza recompilación de módulos nativos)
RUN npm install

# Copiar el código
COPY . .

EXPOSE 3002

CMD ["npm", "start"]
