CREATE EXTENSION IF NOT EXISTS postgis;
CREATE TABLE IF NOT EXISTS tourists (id TEXT PRIMARY KEY,name TEXT NOT NULL,phone TEXT UNIQUE NOT NULL,nationality TEXT DEFAULT 'Indian',emergency_contact TEXT NOT NULL,safety_score INT DEFAULT 100,status TEXT DEFAULT 'safe',digital_id_hash TEXT NOT NULL,created_at TIMESTAMPTZ DEFAULT now());
CREATE TABLE IF NOT EXISTS zones (id TEXT PRIMARY KEY,name TEXT NOT NULL,type TEXT NOT NULL,geom geometry(POLYGON,4326) NOT NULL);
CREATE TABLE IF NOT EXISTS locations (id BIGSERIAL PRIMARY KEY,tourist_id TEXT REFERENCES tourists(id),latitude DOUBLE PRECISION,longitude DOUBLE PRECISION,accuracy DOUBLE PRECISION,speed DOUBLE PRECISION,timestamp TIMESTAMPTZ DEFAULT now(),zone_id TEXT,zone_name TEXT,zone_type TEXT,geom geometry(POINT,4326));
CREATE INDEX IF NOT EXISTS locations_geom_idx ON locations USING GIST(geom);
CREATE TABLE IF NOT EXISTS incidents (id TEXT PRIMARY KEY,tourist_id TEXT REFERENCES tourists(id),type TEXT,severity TEXT,status TEXT DEFAULT 'new',latitude DOUBLE PRECISION,longitude DOUBLE PRECISION,assigned_unit TEXT,created_at TIMESTAMPTZ DEFAULT now(),resolved_at TIMESTAMPTZ);
CREATE TABLE IF NOT EXISTS audit_logs (id BIGSERIAL PRIMARY KEY,actor TEXT,action TEXT,target_id TEXT,created_at TIMESTAMPTZ DEFAULT now());
INSERT INTO zones(id,name,type,geom) VALUES
('z1','Shillong Safe Zone','safe',ST_GeomFromText('POLYGON((91.86 25.58,91.90 25.58,91.90 25.60,91.86 25.60,91.86 25.58))',4326)),
('z2','High-Risk Ridge','high-risk',ST_GeomFromText('POLYGON((91.90 25.57,91.94 25.57,91.94 25.59,91.90 25.59,91.90 25.57))',4326)),
('z3','Restricted Forest Area','restricted',ST_GeomFromText('POLYGON((91.90 25.60,91.94 25.60,91.94 25.62,91.90 25.62,91.90 25.60))',4326))
ON CONFLICT(id) DO NOTHING;
