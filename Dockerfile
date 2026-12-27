# Repo hanya perlu berisi dua file: Dockerfile ini dan NYWC-2027.zip
FROM node:22-alpine AS sumber
WORKDIR /src
COPY *.zip ./
RUN [ "$(ls -1 *.zip | wc -l)" -eq 1 ] || { echo "Harus ada tepat SATU file .zip di repo"; exit 1; }; \
    unzip -q *.zip

FROM node:22-alpine
WORKDIR /app
COPY --from=sumber /src/nywc/ ./
RUN npm ci --omit=dev
ENV NODE_ENV=production PORT=3000
EXPOSE 3000
USER node
CMD ["node", "server/server.js"]
