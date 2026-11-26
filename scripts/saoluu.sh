
#!/bin/bash

THU_MUC="$(cd "$(dirname "$0")/.." && pwd)"

DATA="$THU_MUC/data"
BACKUP="$THU_MUC/backup"
LOG="$THU_MUC/logs/backup.log"

mkdir -p "$BACKUP" "$THU_MUC/logs"

THOIGIAN=$(date +"%Y%m%d_%H%M%S")
TENFILE="backup_${THOIGIAN}.tar.gz"
DUONGDAN="$BACKUP/$TENFILE"

echo "===== CHUONG TRINH SAO LUU DU LIEU ====="

if [ -d "$DATA" ]; then

    echo "Dang tien hanh sao luu..."

    if tar -czf "$DUONGDAN" -C "$THU_MUC" data &&
       tar -tzf "$DUONGDAN" >/dev/null 2>&1
    then
        TRANGTHAI="THANH CONG"

        echo "Sao luu thanh cong!"
        echo "Ten file: $TENFILE"
        echo "Dung luong file:"
        du -h "$DUONGDAN"

    else
        TRANGTHAI="THAT BAI"
        echo "Sao luu that bai!"
        rm -f "$DUONGDAN"
    fi

else
    TRANGTHAI="THAT BAI - KHONG CO THU MUC DATA"
    TENFILE="Khong co"

    echo "Khong tim thay thu muc data!"
fi

echo "$(date '+%Y-%m-%d %H:%M:%S') | $TENFILE | $TRANGTHAI" >> "$LOG"

echo ""
echo "===== DANH SACH FILE DA SAO LUU ====="

if ls "$BACKUP"/*.tar.gz >/dev/null 2>&1; then
    ls -lh "$BACKUP"/*.tar.gz
else
    echo "Chua co file sao luu"
fi

echo ""
echo "Da ghi log vao logs/backup.log"
echo "Kich thuoc file sao luu:"
du -h "$DUONGDAN"
