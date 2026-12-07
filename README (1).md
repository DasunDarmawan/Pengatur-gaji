# Pengatur Gaji

Aplikasi web untuk mengatur gaji bulanan: jatah tiap kategori, catatan pengeluaran, target hutang dan dana darurat. Satu file HTML, tanpa proses build, dirancang untuk layar HP.

Ada dua cara pakai:

1. **Tanpa login (data di perangkat saja).** Biarkan `config.js` kosong. Data disimpan di browser masing-masing.
2. **Dengan login dan database (Supabase).** Isi `config.js`. Tiap orang daftar dengan email, datanya tersimpan di database Postgres dan bisa dibuka dari HP atau laptop mana pun.

## Pasang di GitHub Pages

1. Upload `index.html`, `config.js`, dan `README.md` ke repo.
2. Settings > Pages > Source: Deploy from a branch > Branch: `main` / `(root)` > Save.
3. Alamat aplikasi: `https://USERNAME.github.io/NAMA-REPO/`

## Menyalakan login dan database (Supabase)

### 1. Buat proyek
- Daftar di supabase.com, lalu New project (paket Free cukup).
- Simpan password database di tempat aman.

### 2. Buat tabel
- Menu **SQL Editor** > New query.
- Tempel seluruh isi `supabase.sql`, klik **Run**.
- Ini membuat tabel `keuangan`, mengaktifkan Row Level Security (tiap orang hanya bisa membaca dan mengubah datanya sendiri), dan fungsi `hapus_akun`.

### 3. Atur login
Menu **Authentication**:
- **Sign In / Providers > Email**: aktif.
- **URL Configuration**: isi *Site URL* dengan alamat aplikasi, misalnya `https://dasundarmawan.github.io/Pengatur-gaji/`. Tambahkan alamat yang sama ke *Redirect URLs*.
- **Email konfirmasi**, pilih salah satu:
  - Matikan **Confirm email**. Pendaftaran langsung jalan. Konsekuensinya, orang bisa mendaftar dengan email siapa saja tanpa verifikasi.
  - Biarkan menyala dan pasang **SMTP sendiri** (Authentication > Emails > SMTP Settings, misalnya lewat Resend atau Brevo). Tanpa SMTP sendiri, Supabase hanya mengirim email ke anggota tim proyek dan dengan batas sangat kecil, sehingga pengguna umum tidak akan menerima email konfirmasi.
- Tautan **Lupa kata sandi** juga mengirim email, jadi butuh SMTP sendiri untuk dipakai orang lain.

### 4. Isi config.js
Di **Project Settings > API** salin:
- **Project URL**
- **anon / publishable key**

lalu isi `config.js`:

```js
window.PENGATUR_CONFIG = {
  supabaseUrl: "https://xxxx.supabase.co",
  supabaseKey: "eyJ..."
};
```

Kunci anon memang dirancang untuk dipakai di browser, dan aman selama Row Level Security aktif (sudah diatur oleh `supabase.sql`). **Jangan pernah** memakai atau mengunggah kunci `service_role`.

Upload ulang `config.js` ke repo (Add file > Upload files, timpa yang lama), tunggu satu-dua menit, lalu buka alamat aplikasi.

## Hal yang perlu diketahui

- Paket Free Supabase menjeda proyek yang tidak aktif sekitar seminggu. Proyek bisa dipulihkan dari dashboard, tetapi login tidak jalan selama dijeda.
- Mode login butuh internet saat dibuka (library login dimuat dari CDN). Perubahan yang dibuat saat offline tersimpan di perangkat dan dikirim otomatis saat tersambung lagi.
- Tiap akun menyimpan satu dokumen data (maksimal sekitar 500 KB, lebih dari cukup untuk ribuan catatan).
- Pengguna bisa menghapus akun dan semua datanya sendiri di menu Atur > Akun.
- Sebagai pengelola, kamu secara teknis bisa membuka isi database. Kalau aplikasi dipakai orang lain, beri tahu mereka dan sesuaikan teks privasi di menu Akun.
- Cadangan manual tetap ada di menu Atur > Cadangan data.
