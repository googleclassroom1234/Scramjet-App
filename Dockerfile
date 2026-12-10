FROM node:18-alpine

ENV NODE_ENV=production
EXPOSE 8080/tcp

LABEL maintainer="Mercury Workshop"
LABEL summary="Scramjet Demo Image"
LABEL description="Example application of Scramjet"

WORKDIR /app

# Install build tools needed by some native modules
RUN apk add --upgrade --no-cache python3 make g++

# Enable pnpm via corepack
RUN corepack enable

# Copy only the lockfile + package.json first (for better caching)
COPY package.json pnpm-lock.yaml ./

# Install production dependencies with pnpm
RUN pnpm install --prod --frozen-lockfile

# Copy the rest of the app
COPY . .

ENTRYPOINT ["node"]
CMD ["src/index.js"]
