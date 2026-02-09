FROM node:20

WORKDIR /app

# Copy package files first
COPY package.json package-lock.json ./

# Install dependencies
RUN npm install

# Copy rest of the app
COPY . .

# Build Strapi admin panel
RUN npm run build

EXPOSE 1337

# Run Strapi in production mode
CMD ["npm", "run", "start"]

