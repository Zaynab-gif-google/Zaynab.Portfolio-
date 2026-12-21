-- ============================================================
-- Supabase Schema & Security Policies (RLS)
-- Zaynab M. El-Rumaihi Portfolio & Admin Dashboard
-- Run this script once in: Supabase Dashboard -> SQL Editor
-- ============================================================

-- 1. Create portfolio_items table
CREATE TABLE IF NOT EXISTS public.portfolio_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title_en TEXT NOT NULL,
  title_ar TEXT NOT NULL,
  description_en TEXT NOT NULL DEFAULT '',
  description_ar TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL CHECK (category IN (
    'translation',
    'cat-tools',
    'proofreading',
    'document-formatting',
    'academic-research',
    'presentations',
    'excel',
    'graphic-design',
    'cv'
  )),
  file_url TEXT,
  file_type TEXT,
  preview_url TEXT,
  external_url TEXT,
  tags TEXT[] DEFAULT '{}',
  is_featured BOOLEAN DEFAULT false,
  is_visible BOOLEAN DEFAULT true,
  sort_order INTEGER DEFAULT 100,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- 2. Auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS set_portfolio_updated_at ON public.portfolio_items;
CREATE TRIGGER set_portfolio_updated_at
  BEFORE UPDATE ON public.portfolio_items
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- 3. Enable Row Level Security (RLS)
ALTER TABLE public.portfolio_items ENABLE ROW LEVEL SECURITY;

-- Public visitors can READ only visible items
DROP POLICY IF EXISTS "Public read visible portfolio items" ON public.portfolio_items;
CREATE POLICY "Public read visible portfolio items"
  ON public.portfolio_items
  FOR SELECT
  USING (is_visible = true);

-- Authenticated admin can READ ALL items (including hidden)
DROP POLICY IF EXISTS "Admin read all portfolio items" ON public.portfolio_items;
CREATE POLICY "Admin read all portfolio items"
  ON public.portfolio_items
  FOR SELECT
  TO authenticated
  USING (true);

-- Authenticated admin can INSERT items
DROP POLICY IF EXISTS "Admin insert portfolio items" ON public.portfolio_items;
CREATE POLICY "Admin insert portfolio items"
  ON public.portfolio_items
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Authenticated admin can UPDATE items
DROP POLICY IF EXISTS "Admin update portfolio items" ON public.portfolio_items;
CREATE POLICY "Admin update portfolio items"
  ON public.portfolio_items
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Authenticated admin can DELETE items
DROP POLICY IF EXISTS "Admin delete portfolio items" ON public.portfolio_items;
CREATE POLICY "Admin delete portfolio items"
  ON public.portfolio_items
  FOR DELETE
  TO authenticated
  USING (true);

-- 4. Create Storage Buckets (public read, authenticated write)
INSERT INTO storage.buckets (id, name, public)
VALUES ('portfolio-assets', 'portfolio-assets', true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO storage.buckets (id, name, public)
VALUES ('portfolio-files', 'portfolio-files', true)
ON CONFLICT (id) DO NOTHING;

-- Storage policies for portfolio-assets (preview images)
DROP POLICY IF EXISTS "Public read portfolio assets" ON storage.objects;
CREATE POLICY "Public read portfolio assets"
  ON storage.objects FOR SELECT
  USING (bucket_id IN ('portfolio-assets', 'portfolio-files'));

DROP POLICY IF EXISTS "Admin upload portfolio objects" ON storage.objects;
CREATE POLICY "Admin upload portfolio objects"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id IN ('portfolio-assets', 'portfolio-files'));

DROP POLICY IF EXISTS "Admin update portfolio objects" ON storage.objects;
CREATE POLICY "Admin update portfolio objects"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (bucket_id IN ('portfolio-assets', 'portfolio-files'));

DROP POLICY IF EXISTS "Admin delete portfolio objects" ON storage.objects;
CREATE POLICY "Admin delete portfolio objects"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (bucket_id IN ('portfolio-assets', 'portfolio-files'));

-- IMPORTANT SECURITY TIP:
-- In Supabase Dashboard -> Authentication -> Providers -> Email:
-- Disable "Allow new users to sign up" after creating your own admin account,
-- so nobody else can register as an authenticated user!
