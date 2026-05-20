-- Database schema for The-idea-chain

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  role VARCHAR(16) NOT NULL CHECK (role IN ('creator', 'investor', 'both')),
  bio TEXT,
  skills TEXT,
  budget_range VARCHAR(64)
);

CREATE TABLE ideas (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  category VARCHAR(128),
  description TEXT,
  unique_twist TEXT,
  stage VARCHAR(64),
  estimated_cost NUMERIC(12, 2),
  looking_for_partner BOOLEAN DEFAULT FALSE,
  looking_for_investor BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE matches (
  id SERIAL PRIMARY KEY,
  idea_id INTEGER NOT NULL REFERENCES ideas(id) ON DELETE CASCADE,
  matched_idea_id INTEGER NOT NULL REFERENCES ideas(id) ON DELETE CASCADE,
  match_score NUMERIC(5, 2) NOT NULL,
  UNIQUE (idea_id, matched_idea_id)
);

CREATE TABLE partner_requests (
  id SERIAL PRIMARY KEY,
  sender_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  receiver_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  idea_id INTEGER NOT NULL REFERENCES ideas(id) ON DELETE CASCADE,
  message TEXT,
  status VARCHAR(32) NOT NULL DEFAULT 'pending'
);

CREATE TABLE resources (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  type VARCHAR(64),
  link VARCHAR(1024),
  description TEXT
);
