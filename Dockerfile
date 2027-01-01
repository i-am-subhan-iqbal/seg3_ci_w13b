# Stage 1: Build static HTML & CSS with Parcel
FROM node:22-alpine AS builder
WORKDIR /app

# Copy dependency manifests first so Docker caches node_modules
COPY package*.json ./
RUN npm ci

# Copy website source folders (keeps ../styles/index.css working)
COPY . .

# Bundle HTML and CSS into /app/dist
RUN npx parcel build "src/index.html" --dist-dir "dist" --public-url "/"

# Stage 2: Serve only the compiled static files with Nginx
FROM nginx:1.27-alpine
COPY --from=builder /app/dist/ /usr/share/nginx/html/
