# Tugas Shell Script

Repository ini berisi penyelesaian dua tugas:

1. `myprog.sh` menerima satu parameter: `start`, `stop`, `restart`, `reload`, atau `status`.
2. `confirm.sh` menyediakan fungsi `confirm()` dengan nilai balik:
   - `0` untuk Yes
   - `1` untuk No
   - `2` untuk Continue
3. `testp.sh` memuat `confirm.sh`, memanggil fungsi `confirm()`, lalu menampilkan hasilnya.

## Cara menjalankan

```sh
chmod +x myprog.sh confirm.sh testp.sh

./myprog.sh start
./myprog.sh stop
./myprog.sh restart
./myprog.sh reload
./myprog.sh status
./myprog.sh salah
./testp.sh
```

Saat menjalankan `testp.sh`, masukkan `Y`, `N`, atau `C`. Menekan Enter tanpa mengetik jawaban akan dianggap Yes.

## Catatan

`testp.sh` menggunakan `. ./confirm.sh` untuk memuat definisi fungsi ke dalam shell yang sedang berjalan. Karena itu, `confirm.sh` harus berada di folder yang sama saat tes dijalankan.
