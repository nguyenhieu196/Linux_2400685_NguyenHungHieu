#!/bin/bash

THU_MUC="$(cd "$(dirname "$0")/.." && pwd)"
DATA="$THU_MUC/data/sinhvien.txt"

if [ ! -f "$DATA" ]; then
    echo "Khong tim thay file: $DATA"
    exit 1
fi

while true
do
    echo ""
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"

    read -r -p "Nhap lua chon: " chon

    case "$chon" in
        1)
            echo "===== DANH SACH SINH VIEN ====="
            awk -F',' 'NF==3 {
                printf "%-10s %-20s %s\n", $1, $2, $3
            }' "$DATA"
            ;;

        2)
            read -r -p "Nhap ma sinh vien: " ma
            grep -i "^${ma}," "$DATA" || echo "Khong tim thay sinh vien!"
            ;;

        3)
            awk -F',' '
            $3>=5 {dat++}
            $3<5 {khongdat++}
            END {
                print "Sinh vien dat:", dat+0
                print "Sinh vien khong dat:", khongdat+0
            }' "$DATA"
            ;;

        4)
            awk -F',' '{
                tong += $3
                dem++
            }
            END {
                if (dem>0)
                    printf "Diem trung binh: %.2f\n", tong/dem
            }' "$DATA"
            ;;

        5)
            sort -t',' -k3,3nr "$DATA" | head -n 1
            ;;

        6)
            sort -t',' -k3,3nr "$DATA"
            ;;

        0)
            echo "Thoat chuong trinh!"
            exit 0
            ;;

        *)
            echo "Lua chon khong hop le!"
            ;;
    esac
done
