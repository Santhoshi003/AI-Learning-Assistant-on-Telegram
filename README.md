# Personalized AI Learning Assistant on Telegram

This project builds a Telegram bot that acts as a daily learning companion for technical interviews and up-to-date technology insights. It uses OpenClaw skills for onboarding and quiz generation, persistent memory for user preferences, and a scheduled task for the nightly brief.

## What the bot does
- Onboards a new user with a short conversation that captures their technical domains, experience level, goals, and timezone.
- Stores the profile in OpenClaw memory for future use.
- Sends a personalized daily tech brief every evening with 5 interview questions and 3 to 5 technical tidbits.
- Uses web search to make the content current and relevant.

## Project structure
- [skills/user-onboarding/SKILL.md](skills/user-onboarding/SKILL.md) - onboarding flow and memory storage instructions
- [skills/daily-quiz/SKILL.md](skills/daily-quiz/SKILL.md) - daily quiz generation workflow
- [config/openclaw.json](config/openclaw.json) - OpenClaw configuration with a Telegram plugin and model settings
- [Dockerfile](Dockerfile) and [docker-compose.yml](docker-compose.yml) - containerized deployment

## Setup instructions
1. Install Node.js 20+ and Docker Desktop.
2. Install OpenClaw globally:
   ```bash
   npm install -g openclaw
   ```
3. Create a Telegram bot with BotFather and copy the bot token.
4. Copy the example environment file and update it:
   ```bash
   copy .env.example .env
   ```
5. Place the OpenClaw config in your home directory or use the container path below:
   ```bash
   mkdir -p ~/.openclaw
   copy config\openclaw.json ~/.openclaw/openclaw.json
   ```
6. Start the gateway locally:
   ```bash
   openclaw gateway start
   ```
7. In a second terminal, create the onboarding and daily-quiz triggers:
   ```bash
   openclaw standing-orders add --name "trigger-user-onboarding" --if "memory.user_profile_{{user.id}} does not exist" --run-skill "user-onboarding"
   openclaw cron add --name "nightly-tech-brief" --cron "0 21 * * *" --tz "America/New_York" --session isolated --message "Run the daily-quiz skill for the primary user. Use their stored preferences to generate and send the daily brief to them on Telegram." --announce --channel telegram
   ```

## Onboarding trigger choice
The onboarding trigger uses a standing order rather than a webhook. This is a good fit because it is simple to reason about, works well for first-message onboarding, and avoids extra network plumbing while the bot is still in development.

## Containerized run
Build and start the containerized agent with Docker Compose:
```bash
docker compose up --build
```

This uses the local workspace configuration and mounts the project into the container so the skills and configuration are available to the OpenClaw process.

## Notes
- Never commit real secrets. Keep the Telegram token in the environment file or a secure secret store.
- If you prefer a cloud model, update the provider and credentials in the OpenClaw config.
