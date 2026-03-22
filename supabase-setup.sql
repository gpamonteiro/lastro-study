-- Execute no SQL Editor do Supabase Dashboard

-- Tabela de progresso
CREATE TABLE IF NOT EXISTS study_progress (
  user_id TEXT PRIMARY KEY,
  data JSONB NOT NULL DEFAULT '{}',
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS (Row Level Security)
ALTER TABLE study_progress ENABLE ROW LEVEL SECURITY;

-- Política permissiva (para app pessoal)
CREATE POLICY "allow_all" ON study_progress
  FOR ALL USING (true) WITH CHECK (true);

-- Função para auto-update do timestamp
CREATE OR REPLACE FUNCTION update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_timestamp
  BEFORE UPDATE ON study_progress
  FOR EACH ROW EXECUTE FUNCTION update_timestamp();
