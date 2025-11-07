# Word Count Praktikum - MapReduce, Spark RDD, Spark DataFrame
Repository content packaged for upload to GitHub.

## Struktur
- mapper.py         -> Python mapper untuk Hadoop Streaming (MapReduce)
- reducer.py        -> Python reducer untuk Hadoop Streaming (MapReduce)
- run_mr.sh         -> Contoh script menjalankan job Hadoop Streaming
- rdd_wordcount.py  -> Word Count menggunakan PySpark RDD API
- df_wordcount.py   -> Word Count menggunakan PySpark DataFrame API
- input.txt         -> Contoh data (kecil) untuk testing
- requirements.txt  -> Dependensi (opsional)
- .gitignore        -> Git ignore file
- README.md         -> Dokumen ini

## Cara pakai (ringkasan)
1. **MapReduce (Hadoop Streaming)**:
   - Pastikan HDFS & Hadoop berjalan.
   - Upload `input.txt` ke HDFS (`hdfs dfs -put input.txt /user/latihan_mr/input`)
   - Jalankan `run_mr.sh` atau perintah `hadoop jar ...` yang ada di script.

2. **Spark RDD**:
   - Jalankan: `spark-submit rdd_wordcount.py input.txt` (atau path HDFS `hdfs:///path/to/input`)
   - Untuk menyimpan hasil: `spark-submit rdd_wordcount.py input.txt hdfs:///user/you/output_rdd`

3. **Spark DataFrame**:
   - Jalankan: `spark-submit df_wordcount.py input.txt`
   - Untuk menyimpan hasil ke CSV: `spark-submit df_wordcount.py input.txt hdfs:///user/you/output_df`

## Pertanyaan Analisis (pada modul)
- Terdapat komentar & pertanyaan analisis di modul asli (waktu eksekusi, perbandingan sintaks, Lazy Evaluation, Catalyst Optimizer, dsb.).
- Silakan jalankan job pada dataset besar (mis. >1GB) untuk melakukan benchmark.

## Catatan
- Pastikan `PYSPARK_PYTHON` ter-set ke Python3 jika lingkungan Anda memakai virtualenv/conda.
- `requirements.txt` hanya contoh; Spark biasanya membawa dependensi sendiri.
