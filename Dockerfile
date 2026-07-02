FROM node:20-alpine

WORKDIR /app

RUN npm install -g openclaw

COPY . /app

ENV OPENCLAW_HOME=/app/.openclaw

CMD ["sh", "-c", "mkdir -p /app/.openclaw && if [ -f /app/config/openclaw.json ]; then cp /app/config/openclaw.json /app/.openclaw/openclaw.json; fi && openclaw gateway start"]
