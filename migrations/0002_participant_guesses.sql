-- Palpites independentes dos pagamentos e apostas registradas.
CREATE TABLE IF NOT EXISTS participant_guesses (
  participant_id INTEGER PRIMARY KEY REFERENCES participants(id) ON DELETE RESTRICT,
  n1 INTEGER NOT NULL CHECK (typeof(n1) = 'integer' AND n1 BETWEEN 1 AND 60),
  n2 INTEGER NOT NULL CHECK (typeof(n2) = 'integer' AND n2 BETWEEN 1 AND 60),
  n3 INTEGER NOT NULL CHECK (typeof(n3) = 'integer' AND n3 BETWEEN 1 AND 60),
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (n1 < n2 AND n2 < n3)
);
