
# Stage 1: Build the application
FROM node:22-alpine AS builder

WORKDIR /app

# Copy dependency manifests
COPY package*.json ./

# Install all dependencies
RUN npm ci

# Copy TypeScript configuration and source
COPY tsconfig*.json ./
COPY src ./src

# Compile TypeScript
RUN npm run build

# Remove development dependencies
RUN npm prune --omit=dev


# Stage 2: Production runtime
FROM node:22-alpine AS runtime

WORKDIR /app

ENV NODE_ENV=production

# Copy production dependencies
COPY --from=builder /app/node_modules ./node_modules

# Copy compiled JavaScript
COPY --from=builder /app/dist ./dist

# Application listens on port 3000
EXPOSE 3000

# Start the application
CMD ["node", "dist/server.js"]
