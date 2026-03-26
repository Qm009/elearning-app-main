FROM node:18-alpine as build

WORKDIR /app
COPY package*.json ./
RUN npm install

COPY . .
# We need to build the frontend. Pass VITE_API_BASE_URL to connect to the backend
ARG VITE_API_BASE_URL=http://localhost:5000
ENV VITE_API_BASE_URL=$VITE_API_BASE_URL

RUN npm run build

FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
# Also copy a custom nginx.conf if SPA routing is needed, or just let Vercel/SPA fallbacks handle it.
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
