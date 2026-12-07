#!/bin/sh
# Program untuk memproses perintah layanan melalui parameter pertama.

if [ "$#" -ne 1 ]; then
    echo "Error: masukkan tepat satu parameter."
    echo "Usage: $0 {start|stop|restart|reload|status}"
    exit 1
fi

case "$1" in
    start)
        echo "Ini adalah start"
        ;;
    stop)
        echo "Ini adalah stop"
        ;;
    restart)
        echo "Ini adalah restart"
        ;;
    reload)
        echo "Ini adalah reload"
        ;;
    status)
        echo "Ini adalah status"
        ;;
    *)
        echo "Error: parameter '$1' tidak valid."
        echo "Usage: $0 {start|stop|restart|reload|status}"
        exit 1
        ;;
esac

exit 0
