-- Buat skema SALAM
CREATE SCHEMA IF NOT EXISTS SALAM AUTHORIZATION postgres;

-- Buat tabel mahasiswas dengan constraint PK, UNIQUE, CHECK
CREATE TABLE IF NOT EXISTS SALAM.mahasiswas (
  id SERIAL PRIMARY KEY,
  nim VARCHAR(20) NOT NULL UNIQUE,
  nama VARCHAR(100) NOT NULL,
  email VARCHAR(120) UNIQUE,
  angkatan INT NOT NULL,
  ipk NUMERIC(3,2) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
  CONSTRAINT chk_angkatan_range CHECK (angkatan BETWEEN 2000 AND 2099),
  CONSTRAINT chk_ipk_range CHECK (ipk >= 0.00 AND ipk <= 4.00)
);

-- Index tambahan (pembeda)
CREATE INDEX IF NOT EXISTS idx_mahasiswas_nama ON SALAM.mahasiswas (nama);

-- Trigger untuk update updated_at (pembeda)
CREATE OR REPLACE FUNCTION SALAM.touch_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at := NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS mahasiswas_touch_updated_at ON SALAM.mahasiswas;
CREATE TRIGGER mahasiswas_touch_updated_at
BEFORE UPDATE ON SALAM.mahasiswas
FOR EACH ROW EXECUTE FUNCTION SALAM.touch_updated_at();