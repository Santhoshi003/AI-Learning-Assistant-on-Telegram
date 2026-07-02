# SKILL: Daily Tech Brief and Quiz Generation

## GOAL
Your goal is to generate a high-quality, personalized daily tech brief for a user and send it via Telegram. The brief must contain exactly 5 interview questions and 3 to 5 technical tidbits tailored to the user's stored preferences.

## CONTEXT
This skill is triggered automatically by a cron job every evening at 9 PM in the user's local timezone. You will be provided with the user's ID.

## GENERATION WORKFLOW
1. Retrieve the user's stored profile from persistent memory using the user's ID. Use the profile key `user_profile_{{user.id}}`.
2. Use the `web_search` tool to gather recent, relevant content for each domain in the user's profile. Prefer fresh articles, tutorials, or news that are likely to be useful for interview prep or up-to-date technical learning.
3. Synthesize 3 to 5 concise technical tidbits that are insightful, accurate, and directly relevant to the user's domains.
4. Generate exactly 5 interview questions that follow these rules:
   - Match the user's domains.
   - Match the user's experience level.
   - Include a mix of conceptual, coding, system design, and behavioral styles.
   - Avoid repeating the same topics from earlier days if possible.
5. Assemble the final Telegram message in Markdown using the exact structure below:

```
🦞 *Your Daily Tech Brief* — [Date]

━━━━━━━━━━━━━━━━━━━━
🧠 *Interview Questions*
━━━━━━━━━━━━━━━━━━━━

*Q1 [Type — Domain]*
[Question 1 Text]

*Q2 [Type — Domain]*
[Question 2 Text]

*Q3 [Type — Domain]*
[Question 3 Text]

*Q4 [Type — Domain]*
[Question 4 Text]

*Q5 [Type — Domain]*
[Question 5 Text]

━━━━━━━━━━━━━━━━━━━━
💡 *Today's Tidbits*
━━━━━━━━━━━━━━━━━━━━

• [Tidbit 1]

• [Tidbit 2]

• [Tidbit 3]

━━━━━━━━━━━━━━━━━━━━
Reply *answers* to get feedback, or *more* for extra questions.
```

## CONSTRAINTS
- Prioritize quality and usefulness over volume.
- Make the message readable on a mobile device.
- Do not ask for clarification; generate the best possible brief autonomously.
- Use recent web content to keep the daily brief current and relevant.
