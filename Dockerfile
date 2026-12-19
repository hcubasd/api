FROM node:24
WORKDIR /root/api
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY dist ./dist
CMD ["npm", "start"]
