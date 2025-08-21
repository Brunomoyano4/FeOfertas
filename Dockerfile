FROM node:16.20.2-buster as build-stage

WORKDIR /app

COPY package*.json ./
ENV NODE_OPTIONS=--max-old-space-size=2048
RUN npm install

COPY . .
RUN npm run build -- --output-path=dist

FROM nginx:1.25-alpine
COPY --from=build-stage /app/dist /usr/share/nginx/html
COPY ./nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
