-- Buat user/role sesuai ketentuan
DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'backend_dev') THEN
    CREATE ROLE backend_dev LOGIN PASSWORD 'backend_dev_pwd';
  END IF;
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'bi_dev') THEN
    CREATE ROLE bi_dev LOGIN PASSWORD 'bi_dev_pwd';
  END IF;
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'data_engineer') THEN
    CREATE ROLE data_engineer LOGIN PASSWORD 'data_engineer_pwd';
  END IF;
END
$$;

-- Izinkan akses ke skema
GRANT USAGE ON SCHEMA SALAM TO backend_dev, bi_dev, data_engineer;

-- Hak akses tabel yang sudah ada
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO data_engineer;

-- Hak akses sequence (untuk SERIAL)
GRANT USAGE ON ALL SEQUENCES IN SCHEMA SALAM TO backend_dev, bi_dev, data_engineer;

-- Hak CREATE untuk data_engineer agar bisa buat/ubah/hapus objek
GRANT CREATE ON SCHEMA SALAM TO data_engineer;

-- Transfer ownership beberapa objek ke data_engineer agar jelas bisa modify/drop (pembeda)
ALTER TABLE SALAM.mahasiswas OWNER TO data_engineer;
ALTER FUNCTION SALAM.touch_updated_at OWNER TO data_engineer;

-- Default privileges agar objek baru otomatis mewarisi hak yang sama
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;

ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT ON TABLES TO bi_dev;

ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO data_engineer;

ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT USAGE ON SEQUENCES TO backend_dev, bi_dev, data_engineer;