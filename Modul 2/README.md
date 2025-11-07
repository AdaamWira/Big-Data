# Praktikum Data Integrasi - Sqoop, Flume, Kafka

Paket ini berisi file konfigurasi dan skrip contoh untuk praktik Data Ingestion:
- Sqoop (MySQL -> HDFS)
- Flume (Netcat source -> Logger sink)
- Kafka (create topic, produce, consume)

## Isi Paket
- mysql_setup.sql         -> SQL untuk membuat DB `company` dan tabel `employees`
- sqoop_import.sh         -> Contoh perintah Sqoop import (edit kredensial)
- netcat-logger.conf      -> Konfigurasi Flume agent (netcat -> logger)
- flume_run.sh            -> Contoh perintah menjalankan Flume agent
- kafka_instructions.sh   -> Script berisi langkah menjalankan Zookeeper/Kafka, create topic, produce/consume
- README.md               -> Dokumen ini
- LICENSE                 -> MIT License
- .gitignore
- sample_output_notes.txt -> Catatan hasil yang diharapkan dan verifikasi per langkah

## Cara menggunakan (ringkasan)
1. **Sqoop**:
   - Pastikan MySQL berjalan, isi `mysql_setup.sql` di MySQL (`mysql -u root -p < mysql_setup.sql`).
   - Pasang konektor JDBC MySQL di $SQOOP_HOME/lib.
   - Edit `sqoop_import.sh` untuk username/password dan jalankan: `bash sqoop_import.sh`

2. **Flume**:
   - Letakkan `netcat-logger.conf` di direktori conf Flume.
   - Jalankan `bash flume_run.sh` untuk memulai agent.
   - Kirim pesan ke port yang dikonfigurasi (contoh: `nc localhost 44444`) dan lihat log agent.

3. **Kafka**:
   - Jalankan Zookeeper & Kafka broker sesuai `kafka_instructions.sh` (jalankan tiap langkah di terminal terpisah).
   - Buat topic `uji-praktikum`, gunakan console-producer untuk mengirim pesan, dan console-consumer untuk membaca.

## Cara membuat repository GitHub (upload paket ini)
1. Buat repository baru di GitHub (web UI).
2. Di direktori paket lokal, jalankan:
   ```bash
   git init
   git add .
   git commit -m "Praktikum Data Integrasi: Sqoop Flume Kafka examples"
   git branch -M main
   git remote add origin https://github.com/<USERNAME>/<REPO>.git
   git push -u origin main
   ```
3. Jika Anda ingin, ganti README.md dengan laporan praktikum dan hasil benchmark.

## Catatan
- Saya tidak dapat membuat repository GitHub atas nama Anda. Ikuti instruksi di atas untuk upload ke akun GitHub Anda.
