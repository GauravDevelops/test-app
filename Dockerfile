FROM node

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PWD=qwerty

WORKDIR /testapp

COPY package*.json ./

RUN npm install

COPY . .

CMD ["node", "server.js"]