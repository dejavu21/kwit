CREATE DATABASE IF NOT EXISTS kwitansi_db;
USE kwitansi_db;

CREATE TABLE IF NOT EXISTS kwitansi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nomor_kwitansi VARCHAR(50) UNIQUE NOT NULL,
    tanggal DATE NOT NULL,
    nama_pembayar VARCHAR(100) NOT NULL,
    alamat_pembayar TEXT,
    uang_sebesar VARCHAR(255) NOT NULL,
    untuk_pembayaran VARCHAR(255) NOT NULL,
    terbilang VARCHAR(500) NOT NULL,
    jumlah_uang DECIMAL(15,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Data contoh
INSERT INTO kwitansi (nomor_kwitansi, tanggal, nama_pembayar, alamat_pembayar, uang_sebesar, untuk_pembayaran, terbilang, jumlah_uang) VALUES
('KW-001/2024', '2024-01-15', 'PT. Jaya Abadi', 'Jl. Sudirman No. 123, Jakarta', 'Rp 5.000.000', 'Pembayaran pembelian peralatan kantor', 'Lima juta rupiah', 5000000),
('KW-002/2024', '2024-01-16', 'Budi Santoso', 'Jl. Melati No. 45, Bandung', 'Rp 2.500.000', 'Pembayaran sewa kendaraan', 'Dua juta lima ratus ribu rupiah', 2500000);