-- Supabase PostgreSQL Schema Definition
-- DR. Mohamed Abdellatif Law Firm Platform

-- Create consultations table
CREATE TABLE IF NOT EXISTS consultations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT NOT NULL,
    date DATE NOT NULL,
    time TEXT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Create contact messages table
CREATE TABLE IF NOT EXISTS contact_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    subject TEXT NOT NULL,
    message TEXT NOT NULL,
    file_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable Row Level Security (RLS) for data privacy and security
ALTER TABLE consultations ENABLE ROW LEVEL SECURITY;
ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;

-- Create policies to allow public visitors to submit data (inserts)
CREATE POLICY "Allow public inserts on consultations" ON consultations
    FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public inserts on contact_messages" ON contact_messages
    FOR INSERT WITH CHECK (true);

-- Create policies to restrict reading data to authenticated administrators only
CREATE POLICY "Restrict SELECT on consultations to authenticated staff" ON consultations
    FOR SELECT TO authenticated USING (true);

CREATE POLICY "Restrict SELECT on contact_messages to authenticated staff" ON contact_messages
    FOR SELECT TO authenticated USING (true);
