#!/bin/sh
# Fungsi konfirmasi: YES=0, NO=1, CONTINUE=2.

confirm() {
    YES="Y"
    NO="N"
    CONT="C"

    while :
    do
        printf "(Y)es/(N)o/(C)ontinue? [Y] "
        read answer

        # Jika pengguna langsung menekan Enter, pilihan dianggap YES.
        if [ -z "$answer" ]; then
            answer="$YES"
        fi

        # Ubah jawaban menjadi huruf kecil agar menerima y, Y, yes, dan YES.
        answer=$(printf "%s" "$answer" | tr '[:upper:]' '[:lower:]')

        case "$answer" in
            y|yes)
                return 0
                ;;
            n|no)
                return 1
                ;;
            c|continue)
                return 2
                ;;
            *)
                echo "Masukkan Y/Yes, N/No, atau C/Continue."
                ;;
        esac
    done
}
