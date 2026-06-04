#ETAPA 1: BUILD
FROM node:20-alpine AS builder

#definir el directorio de trabajo
WORKDIR /app

COPY package*.json ./

#instalar las dependencias
RUN npm ci

#copiar el resto de los archivos
COPY . .

#construir la aplicación
RUN npm run build

#ETAPA 2: RUNTIME (imagen final)
FROM node:20-alpine

#definir el directorio de trabajo
WORKDIR /app

#activar optimizaciones de rendimiento para producción
ENV NODE_ENV=production

COPY package*.json ./

RUN npm ci --omit=dev

#copiar los archivos construidos desde la etapa de build
COPY --from=builder /app/dist ./dist

CMD ["node", "dist/main.js"]