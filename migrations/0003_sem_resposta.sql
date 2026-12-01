-- Novo status "sem_resposta": a empresa não respondeu, o que é diferente de
-- recusar ("sem_interesse") e permite tentar de novo mais tarde. O SQLite não
-- altera um CHECK existente, então a tabela é recriada com os mesmos dados.
CREATE TABLE leads_novo (
  id          TEXT PRIMARY KEY,
  name        TEXT NOT NULL,
  niche       TEXT NOT NULL DEFAULT '',
  area        TEXT NOT NULL DEFAULT '',
  reviews     INTEGER NOT NULL DEFAULT 0,
  rating      REAL,
  phone       TEXT NOT NULL DEFAULT '',
  wa          TEXT NOT NULL DEFAULT '',
  priority    INTEGER NOT NULL DEFAULT 2,
  sort_order  INTEGER NOT NULL DEFAULT 0,
  finding     TEXT NOT NULL DEFAULT '',
  offer       TEXT NOT NULL DEFAULT '',
  check_note  TEXT NOT NULL DEFAULT '',
  message     TEXT NOT NULL DEFAULT '',
  ad_url      TEXT NOT NULL DEFAULT '',
  links       TEXT NOT NULL DEFAULT '[]',
  source      TEXT NOT NULL DEFAULT '',
  status      TEXT NOT NULL DEFAULT 'novo'
              CHECK (status IN ('novo', 'enviado', 'respondeu', 'conversa', 'fechado', 'sem_interesse', 'sem_resposta')),
  notes       TEXT NOT NULL DEFAULT '',
  sent_at     TEXT,
  created_at  TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  updated_at  TEXT,
  followup_at TEXT
);

INSERT INTO leads_novo (id, name, niche, area, reviews, rating, phone, wa, priority, sort_order, finding, offer, check_note, message, ad_url, links, source, status, notes, sent_at, created_at, updated_at, followup_at)
SELECT id, name, niche, area, reviews, rating, phone, wa, priority, sort_order, finding, offer, check_note, message, ad_url, links, source, status, notes, sent_at, created_at, updated_at, followup_at FROM leads;

DROP TABLE leads;
ALTER TABLE leads_novo RENAME TO leads;
CREATE INDEX IF NOT EXISTS leads_order ON leads (priority, sort_order);
