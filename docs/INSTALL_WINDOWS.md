# Instalasi Windows (pemula)

Host dan pemain kedua mengikuti langkah 1–5 yang sama. Status: **panduan launcher ini belum diuji di PC**; untuk impor save ke CurseForge, ikuti `docs/INSTALL_CURSEFORGE_ANT-PROTO-01.md`.

## Yang dibutuhkan
- Minecraft **Java Edition** asli, satu akun per pemain.
- Internet dan beberapa GB ruang kosong.
- Modrinth App dari https://modrinth.com/app (Java 25 untuk 26.3 diunduh otomatis oleh launcher).

## 1. Buat instance
1. Buka Modrinth App, login akun Microsoft.
2. Create new instance: nama `Antarctica`, Game version `26.3`, Loader `Fabric`.
3. Pada Loader version pilih **Other → 0.19.5**.

## 2. Tambah mod (versi harus persis)
Buka instance → Add content. Untuk tiap mod, buka tab **Versions** lalu pilih versinya. Jangan asal klik Install, karena itu mengambil versi terbaru.

| Mod | Versi |
|---|---|
| Fabric API | `0.168.0+26.3` |
| Hardcore winter | `1.5+26.3-fabric` target (CANDIDATE; confirm exact file metadata and requirements first; fallback: `1.4.3+26.3-fabric`) |
| Essential Mod | `1.5.2` (Fabric 26.3) |

Jangan tekan **Update all**. Jangan menambah mod lain.

Untuk tes lapisan pertama (L0 di `testing/PROTOTYPE_01.md`), pasang Fabric API dan Essential dulu, cek bisa join, baru tambah Hardcore winter. Lithium, FerriteCore, dan Sodium baru ditambahkan di L2; setelah itu jalankan skrip dengan tambahan `-AllowLayers`.

## 3. Cek file
1. Unduh repo ini (tombol Code → Download ZIP), lalu ekstrak.
2. Di Modrinth App buka folder instance, lalu salin alamat folder `mods`.
3. Di folder hasil ekstrak, buka `modpack\scripts`, ketik `powershell` di address bar, Enter.
4. Jalankan (ganti alamatnya):

       powershell -ExecutionPolicy Bypass -File .\verify-mods.ps1 -ModsFolder "C:\alamat\folder\mods"

Jika Essential tampil `UNKNOWN` atau `WRONG`, jangan diabaikan: kirim output-nya untuk diperiksa (skrip belum pernah dicocokkan dengan data Modrinth asli).

`ExecutionPolicy Bypass` hanya berlaku untuk perintah itu. Baca dulu isi skripnya bila ragu. Hasil harus `RESULT: PASS`. Kirim output kedua pemain ke repo/obrolan; 16 karakter `sha512` tiap mod harus sama.

## 4. Jalankan sekali
Klik Play sampai title screen muncul, lalu cek menu Essential tampil. Kalau crash, simpan `logs\latest.log` dan folder `crash-reports`.

## 5. Tambah teman
Di menu Social milik Essential, tambahkan username pemain lain dan terima undangannya.

## 6. Host: ANT-PROTO-01
1. Ikuti `docs/INSTALL_CURSEFORGE_ANT-PROTO-01.md` untuk membuat profil terpisah dan menyalin `ANT-PROTO-01.zip` ke folder `saves`.
2. Pastikan versi mod sudah terpasang sebelum membuka world karena Hardcore Winter mengubah worldgen.
3. Singleplayer → pilih `ANT-PROTO-01`; periksa Survival dan difficulty Normal.
4. Host lewat Essential lalu undang pemain kedua. Guest menerima undangan dari notifikasi atau menu Social.

PC host harus tetap menyala dan game terbuka; dunia tersimpan di PC host.

## Backup dan rollback
Keluar dari dunia, lalu:

    powershell -ExecutionPolicy Bypass -File .\backup-world.ps1 -WorldFolder "C:\alamat\instance\saves\ANT-PROTO-01"

Restore: ganti nama folder dunia yang rusak (jangan dihapus), lalu ekstrak zip backup ke `saves`.
