-- ====================================================================
-- STARTELEC — TABLE CORBEILLE (exécuter dans Supabase SQL Editor)
-- ====================================================================

CREATE TABLE IF NOT EXISTS corbeille (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  type_document text NOT NULL,
  donnees jsonb NOT NULL,
  date_suppression timestamptz DEFAULT now() NOT NULL,
  utilisateur_id text,
  original_id text
);

ALTER TABLE corbeille ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Admin full access corbeille" ON corbeille;
CREATE POLICY "Admin full access corbeille" ON corbeille
  FOR ALL TO authenticated USING (true) WITH CHECK (true);
