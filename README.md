# The-idea-chain

The Idea Chain helps creators connect, but users should avoid sharing confidential details until they have proper agreements in place. We recommend using NDAs, notaries, provisional patent resources, and legal guidance before disclosing sensitive invention details.

Turn your idea into a real thing, without doing it alone.

Find your missing half of the plan.

Where dreamers become builders, and builders find their people.

The Idea Chain: connect, protect, fund, and build your next big idea.

People can sign up, post an idea, browse ideas, and request to connect.

## Database Schema

This repository defines the initial entity model for The-idea-chain.

- `users`
  - `id`
  - `name`
  - `email`
  - `role`: `creator`, `investor`, `both`
  - `bio`
  - `skills`
  - `budget_range`

- `ideas`
  - `id`
  - `user_id`
  - `title`
  - `category`
  - `description`
  - `unique_twist`
  - `stage`
  - `estimated_cost`
  - `looking_for_partner`
  - `looking_for_investor`
  - `created_at`

- `matches`
  - `id`
  - `idea_id`
  - `matched_idea_id`
  - `match_score`

- `partner_requests`
  - `id`
  - `sender_id`
  - `receiver_id`
  - `idea_id`
  - `message`
  - `status`

- `resources`
  - `id`
  - `title`
  - `type`
  - `link`
  - `description`

See `schema.sql` for the SQL table definitions.