#!/bin/bash
# === Konfigurasi ===
SOURCE_DIR="source_files"
BACKUP_DIR="backup"
LOG_FILE="logs/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$TIMESTAMP.tar.gz"
echo "=== Backup dijalankan pada $TIMESTAMP ===" >> $LOG_FILE
# 1. Cari file berdasarkan ekstensi & tanggal modifikasi
FILES=$(find "$SOURCE_DIR" -name "*.txt" -o -name "*.pdf" -mtime -1)

if [ -z "$FILES" ]; then
echo "Tidak ada file yang memenuhi kriteria." >> $LOG_FILE
echo "Backup gagal: tidal ada file ditemukan."
exit 1
fi

# 2. Kompres file
tar -czf "$BACKUP_DIR/$BACKUP_NAME" $FILES 2>> $LOG_FILE

# 3. Cek apakah proses berhasil
if [ $? -eq 0 ]; then
echo "Backup berhasil: $BACKUP_NAME" >> $LOG_FILE
echo "Backup berhasil!"
else
echo "Backup gagal saat proses kompress>" >> $LOG_FILE
echo "Backup gagal!"
exit 1
fi
