-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. ENUMS (Status-based flow)
CREATE TYPE user_role AS ENUM ('masyarakat', 'pengelola', 'instansi', 'admin');
CREATE TYPE status_lahan AS ENUM ('tersedia', 'dipesan', 'terisi', 'tidak_layak');
CREATE TYPE status_pemesanan AS ENUM ('draft', 'menunggu_dokumen', 'menunggu_validasi', 'ditolak', 'boleh_bayar', 'selesai', 'batal');
CREATE TYPE status_dokumen AS ENUM ('menunggu', 'valid', 'ditolak');
CREATE TYPE status_pembayaran AS ENUM ('menunggu', 'lunas', 'gagal');

-- 2. USERS (Extends Supabase Auth)
-- Note: Requires a trigger on auth.users in production, but for now we create the table.
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    nik TEXT,
    phone TEXT,
    role user_role DEFAULT 'masyarakat',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. PEMAKAMAN (TPU)
CREATE TABLE IF NOT EXISTS public.pemakaman (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nama TEXT NOT NULL,
    alamat TEXT NOT NULL,
    kota TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    total_luas DOUBLE PRECISION, -- Meter persegi
    image_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. LAHAN MAKAM (Plots)
CREATE TABLE IF NOT EXISTS public.lahan_makam (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    pemakaman_id UUID REFERENCES public.pemakaman(id) ON DELETE CASCADE,
    blok VARCHAR(10) NOT NULL,
    nomor VARCHAR(10) NOT NULL,
    tipe VARCHAR(50) DEFAULT 'standar', -- standar, keluarga
    harga DECIMAL(12, 2) NOT NULL DEFAULT 0,
    status status_lahan DEFAULT 'tersedia',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5. JENAZAH
CREATE TABLE IF NOT EXISTS public.jenazah (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nama TEXT NOT NULL,
    nik TEXT,
    tanggal_lahir DATE,
    tanggal_wafat DATE NOT NULL,
    jenis_kelamin VARCHAR(20),
    agama VARCHAR(50),
    ahli_waris_id UUID REFERENCES public.profiles(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 6. PEMESANAN
CREATE TABLE IF NOT EXISTS public.pemesanan (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES public.profiles(id),
    lahan_id UUID REFERENCES public.lahan_makam(id),
    jenazah_id UUID REFERENCES public.jenazah(id),
    tanggal_pesan TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status status_pemesanan DEFAULT 'draft',
    total_bayar DECIMAL(12, 2),
    catatan TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 7. DOKUMEN KEMATIAN
CREATE TABLE IF NOT EXISTS public.dokumen_kematian (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    pemesanan_id UUID REFERENCES public.pemesanan(id) ON DELETE CASCADE,
    jenis_dokumen VARCHAR(100), -- 'surat_kematian_rs', 'ktp_jenazah', 'kk'
    file_url TEXT NOT NULL,
    status status_dokumen DEFAULT 'menunggu',
    catatan_penolakan TEXT,
    diperiksa_oleh UUID REFERENCES public.profiles(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 8. PEMBAYARAN
CREATE TABLE IF NOT EXISTS public.pembayaran (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    pemesanan_id UUID REFERENCES public.pemesanan(id) ON DELETE CASCADE,
    metode_pembayaran VARCHAR(50),
    jumlah DECIMAL(12, 2),
    bukti_bayar_url TEXT,
    status status_pembayaran DEFAULT 'menunggu',
    tanggal_bayar TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- RLS POLICIES (Simplified for initial setup, enabled later)
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pemakaman ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lahan_makam ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pemesanan ENABLE ROW LEVEL SECURITY;

-- Policies can be added later, for now we want to ensure tables exist.
