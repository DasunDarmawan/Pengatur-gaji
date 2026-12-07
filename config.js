// Isi dua nilai ini dari Supabase: Project Settings > API.
// Project URL  : alamat proyek, contoh https://abcdefgh.supabase.co
// anon / publishable key : kunci publik (aman ada di sini, asalkan RLS aktif).
// JANGAN PERNAH menaruh service_role key di file ini.
// Kalau dua-duanya dikosongkan, aplikasi jalan tanpa login (data di perangkat saja).
window.PENGATUR_CONFIG = {
  supabaseUrl: "",
  supabaseKey: ""
};
