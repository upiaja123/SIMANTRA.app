-- DATA DUMMY UNTUK TABEL PEMAKAMAN
-- Kolom yang tersedia: nama, alamat, latitude, longitude, image_url, total_luas
INSERT INTO public.pemakaman (nama, alamat, latitude, longitude, image_url, total_luas)
VALUES
('TPU Dreded', 'Jl. Pahlawan, Bogor Selatan', -6.6123, 106.8123, 'https://asset.kompas.com/crops/O_K03x-2dY4M4t4b4Z4g-3x6Z4=/0x0:1000x667/750x500/data/photo/2020/03/24/5e79c6b75c5e8.jpg', 5000),
('TPU Blender', 'Kebon Pedes, Tanah Sareal', -6.5789, 106.7901, 'https://kamboja.co.id/wp-content/uploads/2022/11/tpu-laladon-gede-scale.png', 7000),
('TPU Situ Gede', 'Situ Gede, Bogor Barat', -6.5567, 106.7543, 'https://radarbogor.id/wp-content/uploads/2022/01/pemakaman.jpg', 4000);

-- DATA DUMMY UNTUK LAHAN MAKAM
-- Kolom yang tersedia: pemakaman_id, blok, nomor, tipe, status, harga
-- ENUM status_lahan: 'tersedia', 'dipesan', 'terisi', 'tidak_layak'

INSERT INTO public.lahan_makam (pemakaman_id, blok, nomor, tipe, status, harga)
SELECT id, 'A', 'A-001', 'muslim', 'tersedia', 500000
FROM public.pemakaman WHERE nama = 'TPU Dreded';

INSERT INTO public.lahan_makam (pemakaman_id, blok, nomor, tipe, status, harga)
SELECT id, 'A', 'A-002', 'muslim', 'terisi', 500000
FROM public.pemakaman WHERE nama = 'TPU Dreded';

INSERT INTO public.lahan_makam (pemakaman_id, blok, nomor, tipe, status, harga)
SELECT id, 'B', 'B-101', 'kristen', 'tersedia', 750000
FROM public.pemakaman WHERE nama = 'TPU Dreded';

INSERT INTO public.lahan_makam (pemakaman_id, blok, nomor, tipe, status, harga)
SELECT id, 'C', 'C-055', 'muslim', 'dipesan', 500000
FROM public.pemakaman WHERE nama = 'TPU Blender';
