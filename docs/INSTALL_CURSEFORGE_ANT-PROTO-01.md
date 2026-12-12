# Impor ANT-PROTO-01 ke CurseForge (Windows)

Lakukan ini pada PC host. Pemain kedua hanya perlu memasang profil/mod yang sama; file world berada di PC host.

## 1. Buat profil terpisah

1. Di CurseForge, buat profil Minecraft Java baru khusus prototipe (jangan memakai profil/world utama).
2. Pilih Minecraft `26.3`, modloader `Fabric`, dan Loader `0.19.5`.
3. Pastikan Java yang dipakai Java 25 atau runtime 25 yang disediakan launcher.
4. Jangan lanjut bila CurseForge tidak menawarkan Minecraft 26.3/Fabric. Jangan buka save ini dengan versi atau modloader lain.

## 2. Pasang mod yang sama di host dan guest

Di profil yang sama pada kedua PC, pasang versi persis berikut:

| Mod | Versi |
|---|---|
| Fabric API | `0.168.0+26.3` |
| Hardcore Winter | `1.5+26.3-fabric` |
| Essential | `1.5.2` (target proyek; hosting dua pemain belum diuji) |

Hardcore Winter 1.5 membutuhkan Fabric API; berkas persisnya sudah diuji saat pembuatan server-side dengan Loader `0.19.5` dan Java 25. Sumber versi: https://modrinth.com/version/H5ykTBys. Jangan menambah mod worldgen/cuaca lain. Jangan gunakan Update All.

## 3. Salin save ke profil CurseForge

1. Unduh `ANT-PROTO-01.zip` yang diberikan bersama instruksi ini.
2. Tutup Minecraft sepenuhnya.
3. Di CurseForge, pilih profil prototipe → menu `...` → `Open Folder`.
4. Buka atau buat folder `saves` di dalam folder profil itu.
5. Ekstrak ZIP ke `saves`. Pastikan hasil akhirnya persis seperti ini:

       <folder profil CurseForge>\saves\ANT-PROTO-01\level.dat

   Jangan sampai foldernya bertingkat ganda, misalnya `saves\ANT-PROTO-01\ANT-PROTO-01\level.dat`. Jika `saves\ANT-PROTO-01` sudah ada, berhenti dan buat salinan/ubah nama sebelum menyalin—jangan hapus atau timpa save lain.

## 4. Buka dan host lewat Essential

1. Jalankan profil prototipe, lalu pilih Singleplayer → `ANT-PROTO-01`.
2. Pastikan layar masuk ke Survival dan difficulty Normal. Save ini menyimpan cheats off.
3. Setelah dunia terbuka, gunakan menu Social/Host Essential untuk mengundang pemain kedua.
4. Guest harus menjalankan Minecraft `26.3`, Fabric Loader `0.19.5`, dan mod dengan versi sama, lalu menerima undangan Essential.
5. Host harus tetap menjalankan game; world save tersimpan di PC host.

## Catatan keselamatan dan pengujian

- Buat salinan folder world sebelum menguji lapisan/mod baru. Jangan pernah menguji pada world utama.
- Jangan pindahkan save ke profil dengan versi Hardcore Winter berbeda; perubahan generator dapat menyebabkan perbedaan chunk.
- World ini dibuat dan dibuka ulang oleh server Fabric khusus. Client CurseForge, Essential hosting, join guest, cuaca/HUD client, dan backup/restore belum diuji. Catat hasilnya di `testing/PHASE3_PROTOTYPE_CHECKLIST.md`; jangan anggap lulus sebelum dua pemain benar-benar mencoba.
