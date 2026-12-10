# AjukanApps – Backend

Backend aplikasi **AjukanApps** dibangun menggunakan Laravel sebagai layanan API untuk memfasilitasi pengajuan pembuatan aplikasi baru maupun pembaruan aplikasi oleh Organisasi Perangkat Daerah (OPD) melalui Dinas Komunikasi dan Informatika (Diskominfo).

## 📋 Fitur Utama

- Pengelolaan data pengguna.
- Pengajuan pembuatan aplikasi baru.
- Pengajuan pembaruan aplikasi.
- Pengelolaan dan verifikasi permohonan.
- Penugasan developer.
- Monitoring status pengajuan.
- Pengelolaan tindak lanjut permohonan.
- RESTful API untuk integrasi dengan aplikasi frontend.

## 🛠️ Teknologi

- PHP
- Laravel
- MySQL
- RESTful API
- Composer

## 📌 Persyaratan Sistem

Pastikan perangkat telah memiliki:

- PHP sesuai versi yang didukung project.
- Composer.
- MySQL / MariaDB.
- Git.
- Web Server (Apache / Nginx) atau Laravel Development Server.

## 🚀 Instalasi dan Konfigurasi

### 1. Clone Repository

Clone repository dari GitHub:

```bash
git clone https://github.com/trio-aditya/ajukanapps.git

```

Masuk ke direktori project:

```bash
cd REPOSITORY
```

### 2. Install Dependency

Jalankan perintah berikut untuk menginstal dependency Laravel:

```bash
composer install
```

### 3. Konfigurasi Environment

Salin file `.env.example` menjadi `.env`:

```bash
cp .env.example .env
```

Untuk Windows:

```bash
copy .env.example .env
```

Sesuaikan konfigurasi database pada file `.env`:

```env
APP_NAME=AjukanApps
APP_ENV=local
APP_DEBUG=true
APP_URL=http://127.0.0.1:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ajukanapps
DB_USERNAME=root
DB_PASSWORD=
```

Sesuaikan nama database, username, dan password berdasarkan konfigurasi MySQL masing-masing.

### 4. Generate Application Key

Jalankan perintah:

```bash
php artisan key:generate
```

### 5. Membuat Database

Buat database baru melalui phpMyAdmin atau MySQL dengan nama:

```sql
CREATE DATABASE ajukanapps;
```

### 6. Menjalankan Migration

Jalankan migration untuk membuat struktur tabel database:

```bash
php artisan migrate
```

Jika project menyediakan seeder untuk data awal, jalankan:

```bash
php artisan db:seed
```

Atau jalankan migration dan seeder sekaligus:

```bash
php artisan migrate --seed
```

**Catatan:** Jalankan seeder hanya jika tersedia dan memang diperlukan untuk inisialisasi data aplikasi.

### 7. Storage Link

Jika aplikasi menggunakan penyimpanan file melalui Laravel Storage, jalankan:

```bash
php artisan storage:link
```

### 8. Menjalankan Aplikasi

Jalankan Laravel Development Server:

```bash
php artisan serve
```

Secara default aplikasi dapat diakses melalui:

```text
http://127.0.0.1:8000
```

## 📡 API Endpoint

Endpoint API dikelola melalui file:

```text
routes/api.php
```

Untuk melihat daftar seluruh route yang tersedia, jalankan:

```bash
php artisan route:list
```

Gunakan Postman atau aplikasi API Client lainnya untuk melakukan pengujian endpoint.

## 🧹 Perintah Tambahan

Membersihkan cache aplikasi:

```bash
php artisan optimize:clear
```

Membersihkan konfigurasi cache:

```bash
php artisan config:clear
```

Membersihkan route cache:

```bash
php artisan route:clear
```

## 📁 Struktur Direktori

```text
backend/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   └── Middleware/
│   └── Models/
├── bootstrap/
├── config/
├── database/
│   ├── migrations/
│   ├── seeders/
│   └── factories/
├── public/
├── resources/
├── routes/
│   ├── api.php
│   └── web.php
├── storage/
├── tests/
├── .env.example
├── artisan
├── composer.json
├── composer.lock
└── README.md
```

## 🔐 Keamanan

Beberapa hal yang perlu diperhatikan:

- Jangan mengunggah file `.env` ke repository GitHub.
- Jangan membagikan kredensial database dan API Key.
- Jangan mengunggah file konfigurasi yang berisi informasi rahasia.
- Gunakan `APP_DEBUG=false` pada lingkungan production.
- Pastikan konfigurasi server production telah disesuaikan.

## 👨‍💻 Pengembangan

Untuk pengembangan lebih lanjut, pastikan seluruh perubahan kode telah diuji sebelum diterapkan ke lingkungan production.

---

**AjukanApps – Sistem Informasi Pengajuan Pengembangan Aplikasi**

Dinas Komunikasi dan Informatika

