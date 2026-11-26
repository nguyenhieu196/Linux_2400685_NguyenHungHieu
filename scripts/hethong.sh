
#!/bin/bash

THU_MUC="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$THU_MUC/logs/hethong.log"

{
    echo "===== THONG TIN HE THONG ====="
    echo "Ten nguoi dung: $(whoami)"
    echo "Ten may tinh: $(hostname)"
    echo "Ngay gio: $(date)"
    echo "Phien ban Linux Kernel: $(uname -r)"

    echo ""
    echo "===== DUNG LUONG RAM ====="
    free -h

    echo ""
    echo "===== DUNG LUONG O DIA ====="
    df -h

    echo ""
    echo "===== KIEM TRA KET NOI MANG ====="

    if ping -c 4 -W 2 google.com.vn >/dev/null 2>&1
    then
        echo "Co ket noi mang"
    else
        echo "Khong xac nhan duoc ket noi mang"
    fi

    echo ""
    echo "===== KET THUC ====="

} | tee "$LOG"

