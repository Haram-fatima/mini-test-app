FROM node:18-alpine

WORKDIR /app

# Pehle sirf package files copy karo
COPY package*.json ./

# Dependencies install karo
RUN npm install --production

# Ab baqi code copy karo
COPY . .

EXPOSE 3000

CMD ["npm", "start"]

