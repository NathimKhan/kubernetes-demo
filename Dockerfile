FROM node:22-alpine

WORKDIR /app

# Keep dependency installation reproducible and owned by the non-root runtime user.
RUN chown node:node /app
USER node

COPY --chown=node:node package.json package-lock.json ./
RUN npm ci

COPY --chown=node:node . .

EXPOSE 3000

CMD ["npm", "run", "dev"]
