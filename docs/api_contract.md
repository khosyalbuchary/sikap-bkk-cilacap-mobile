# Kontrak REST API - Skrining TB & HIV BKK Cilacap

| Method | Endpoint | Role | Request Body | Response Utama |
| :--- | :--- | :--- | :--- | :--- |
| POST | `/api/auth/login` | Publik | `email`, `password` | `token`, `user {id, nama, role}` |
| POST | `/api/auth/register` | Publik | `nama`, `nik_paspor`, `email`, `no_hp`, `password` | `message`, `user` |
| POST | `/api/skrining` | Peserta | `lokasi_pos`, `gejala_tb`, `risiko_hiv` | `id_tiket`, `risiko_tb`, `risiko_hiv` |
| GET | `/api/skrining/riwayat` | Peserta | Header `Authorization: Bearer <token>` | List riwayat skrining peserta |
| GET | `/api/skrining/tiket/{id_tiket}` | Petugas | Header `Authorization: Bearer <token>` | Detail skrining untuk validasi QR |
| PUT | `/api/skrining/verifikasi/{id_tiket}` | Petugas | `hasil_tb`, `hasil_hiv`, `status_rujukan`, `catatan` | Status pemeriksaan terupdate |