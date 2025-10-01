# Build stage
FROM node:18-alpine AS build
WORKDIR /app

# Copy package.json files first
COPY backend/package.json backend/
COPY frontend/package.json frontend/

# Install dependencies
RUN npm install --prefix backend
RUN npm install --prefix frontend

# Copy full source
COPY backend backend
COPY frontend frontend

# Build frontend
RUN npm run build --prefix frontend

# Final stage
FROM node:18-alpine
WORKDIR /app

# Copy backend and built frontend from build stage
COPY --from=build /app/backend /app/backend
COPY --from=build /app/frontend/build /app/frontend/build

WORKDIR /app/backend
EXPOSE 3000
CMD ["node", "server.js"]
