FROM node:16.19.1

WORKDIR /usr/src/app/
USER root
RUN mkdir -p /usr/src/app

COPY ./ ./
RUN npm install --registry=https://registry.npm.taobao.org && npm run build:prod
#RUN npm install --registry=https://registry.npmmirror.com && npm run build:prod


