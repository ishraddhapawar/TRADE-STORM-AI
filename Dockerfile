FROM node:20 as build-frontend
WORKDIR /app
# Copy package files and install frontend dependencies
COPY package*.json ./
RUN npm install

# Copy frontend source and build
COPY index.html vite.config.js ./
COPY public ./public
COPY src ./src
RUN npm run build

FROM python:3.10-slim
WORKDIR /app

# Install backend dependencies
COPY server/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend source
COPY server ./server
COPY openenv.yaml ./
COPY README.md ./
COPY training_curves.png ./

# Copy built frontend from previous stage into server/static or wherever we intend to serve it from.
# Actually, the simplest way for HF spaces is to use FastAPI to serve the static files.
COPY --from=build-frontend /app/dist /app/dist

# Let's modify server/main.py slightly to serve the React build if we are running in Docker
# We'll just run uvicorn on port 7860 which is the HF Spaces default port
ENV PORT=7860
ENV PYTHONPATH=/app/server
EXPOSE 7860

# Command to run the application
CMD ["uvicorn", "server.main:app", "--host", "0.0.0.0", "--port", "7860"]
