FROM node:18-alpine

WORKDIR /app

# Secrets baked into the image
ENV DATABASE_URL=postgresql://admin:SuperSecret123!@prod-db.internal:5432/appdb
ENV JWT_SECRET=production-jwt-secret-key-abc
ENV AWS_ACCESS_KEY_ID=AKIAFAKEACCESSKEY03
ENV aws_secret_access_key=mN5pR8sT2vX1yA4bD7fG0hK3jL6qU9wZ

# Running as root (no USER directive)
COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000
CMD ["node", "server.js"]
