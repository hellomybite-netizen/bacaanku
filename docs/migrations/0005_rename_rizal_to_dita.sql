-- Ganti profil editor rizal menjadi dita (keputusan 29 Nov 2026).
-- 0002 sudah pernah dijalankan di produksi (baris slug 'rizal'); file itu tidak diubah.
-- Tidak ada artikel yang tertaut ke authors.id milik rizal saat migrasi ini.
-- /penulis/rizal/ tetap 301 ke /redaksi/ lewat RETIRED_AUTHOR_SLUGS (tidak diubah).

UPDATE authors
   SET slug = 'dita',
       name = 'Dita',
       email = 'dita@bacaankunetwork.com',
       updated_at = unixepoch()
 WHERE slug = 'rizal';
