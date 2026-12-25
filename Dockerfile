FROM node:26-slim

WORKDIR /usr/src/app

# Node.js App
ENV NODE_ENV=development
COPY package*.json ./
RUN npm ci

## Bundle app source
COPY . .
RUN npm run build

# Run app
# npm を挟むと停止時に npm がエラーログを出すため、node を直接起動してシグナルを受け取る
CMD [ "node", "build/js/index.js" ]
