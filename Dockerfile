##Etapa de compilacion
FROM node:27.0.0-alpha.0.2.0-alpine3.24 AS build
WORKDIR /app

COPY package.json ./
RUN npm install --no-audit --no-fund

COPY index.js ./
RUN npm run build

##Etapa de construccion
FROM node:27.0.0-alpha.0.2.0-alpine3.24 AS run
WORKDIR /app

COPY --from=build /app/dist/index.js ./index.js

##Etapa de runtime
CMD ["node", "index.js"]
