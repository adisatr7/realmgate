FROM oven/bun:latest
WORKDIR /app
ENV NODE_ENV=development

# Install dependencies using bun
COPY package.json bun.lock ./
RUN bun install

# Copy source for live reload (compose will mount over this in dev)
COPY . .

EXPOSE 6969
CMD ["bun", "run", "dev", "--", "--host", "0.0.0.0", "--port", "6969"]
