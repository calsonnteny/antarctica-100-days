# Checklist prototipe (dunia ANT-PROTO-01, bukan dunia final)

Isi PASS / FAIL / catatan. Semua tes client/Essential dua pemain saat ini **belum dijalankan**. Save prototipe sudah dibuat dan diverifikasi server-side; itu tidak mengubah status checklist multiplayer.

## Host
| # | Tes | Hasil |
|---|---|---|
| H1 | verify-mods.ps1 PASS | |
| H2 | Title screen tanpa crash | |
| H3 | Dunia baru: salju/badai aktif | |
| H4 | Host lewat Essential berhasil | |
| H5 | Setelah stop hosting dan buka ulang, progres kedua pemain utuh | |
| H6 | backup-world.ps1 berhasil, dan salinan hasil restore bisa dibuka | |

## Pemain kedua
| # | Tes | Hasil |
|---|---|---|
| G1 | verify-mods.ps1 PASS, hash sama dengan host | |
| G2 | Join lewat undangan | |
| G3 | HUD dingin, kabut, partikel salju tampil | |
| G4 | Keluar lalu join lagi 3 kali; inventory dan posisi utuh | |

## Berdua
| # | Tes | Hasil |
|---|---|---|
| B1 | Cuaca terlihat sama di kedua layar | |
| B2 | Tanpa sumber panas: kedua pemain kedinginan lalu terkena damage | |
| B3 | Dekat furnace/campfire: kedua pemain pulih | |
| B4 | Lentera di off hand: nyala, isi ulang Fish Oil, hangat | |
| B5 | Greenhouse (kaca + cahaya langit + panas) menumbuhkan tanaman | |
| B6 | Fish trap menghasilkan ikan | |
| B7 | Sled dinaiki guest tanpa desync | |
| B8 | Mati dan respawn, masing-masing sekali | |
| B9 | Nether pergi-pulang berdua | |
| B10 | Berpencar jauh 10 menit: tanpa crash atau lag parah | |
| B11 | Sesi 45 menit: catat FPS dan RAM kedua PC | |

## Gerbang lulus
H1–H5, G1–G4, B1–B3, B8 wajib PASS; tidak ada crash dalam dua sesi 45 menit; backup terbukti bisa direstore. Baru setelah itu boleh membuat dunia final.

Gagal: catat langkahnya, lampirkan `latest.log` (hapus dulu username/alamat IP bila ada).
