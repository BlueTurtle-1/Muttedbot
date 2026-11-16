FROM node:22-bookworm
WORKDIR /MuttedBot
COPY ./package.json .
COPY ./package-lock.json .
RUN npm ci --omit=dev
COPY . . 
CMD ["npm", "start"]   