org 100h

jmp mulai

; ======================
; DATA
; ======================

username db 20 dup('$')
password db 20 dup('$')

inputUser db 20 dup('$')
inputPass db 20 dup('$')

buku1 db '1. Bumi [Tere Liye, Series Bumi]','$'
buku2 db '2. Bulan [Tere Liye, Series Bumi 2]','$'
buku3 db '3. Matahari [Tere Liye, Series Bumi 3]','$'

msgBuatUser db 13,10,'Buat Username : $'
msgBuatPass db 13,10,'Buat Password : $'

msgUser db 13,10,'Masukkan Username : $'
msgPass db 13,10,'Masukkan Password : $'

msgLogin db 13,10,'Login Berhasil!$'
msgGagal db 13,10,'Login Gagal!$'
msgLimit db 13,10,'Login gagal 3 kali. Program ditutup.$'

menu db 13,10,'===== SISTEM PERPUSTAKAAN =====',13,10
     db '1. Lihat Buku',13,10
     db '2. Pinjam Buku',13,10
     db '3. Kembalikan Buku',13,10
     db '4. Lihat Buku Dipinjam',13,10
     db '5. Keluar',13,10
     db 'Pilih Menu : $'

msgPinjam db 13,10,'Buku berhasil dipinjam!$'
msgKembali db 13,10,'Buku berhasil dikembalikan!$'
msgKeluar db 13,10,'Terima kasih.$'
msgSalah db 13,10,'Menu tidak tersedia!$'

msgBelum db 13,10,'Belum ada buku yang dipinjam.$'
msgHabis db 13,10,'Stok buku habis!$'
msgMaxPinjam db 13,10,'Maksimal 3 buku!$'

pilihBuku db 13,10,'Pilih Buku (1-3) : $'

txtStok db ' Stok: $'
newline db 13,10,'$'

; ======================
; VARIABEL
; ======================

stok1 db 9
stok2 db 8
stok3 db 7

slotPinjam1 db 0
slotPinjam2 db 0
slotPinjam3 db 0

jumlahPinjam db 0
loginCount db 0

; ======================
; PROGRAM
; ======================

mulai:

mov dx, offset msgBuatUser
mov ah,09h
int 21h

mov si, offset username
call input_string

mov dx, offset msgBuatPass
mov ah,09h
int 21h

mov si, offset password
call input_string

; ======================
; LOGIN
; ======================

login:

mov dx, offset msgUser
mov ah,09h
int 21h

mov si, offset inputUser
call input_string

mov dx, offset msgPass
mov ah,09h
int 21h

mov si, offset inputPass
call input_string

mov si, offset inputUser
mov di, offset username
call compare_string

cmp al,1
jne login_gagal

mov si, offset inputPass
mov di, offset password
call compare_string

cmp al,1
jne login_gagal

mov byte ptr [loginCount],0

mov dx, offset msgLogin
mov ah,09h
int 21h

jmp menu_utama

login_gagal:

inc byte ptr [loginCount]

mov dx, offset msgGagal
mov ah,09h
int 21h

cmp byte ptr [loginCount],3
je batas_login

jmp login

batas_login:

mov dx, offset msgLimit
mov ah,09h
int 21h

mov ah,4Ch
int 21h

; ======================
; MENU
; ======================

menu_utama:

mov dx, offset menu
mov ah,09h
int 21h

mov ah,01h
int 21h

cmp al,'1'
je lihat_buku

cmp al,'2'
je pinjam_buku

cmp al,'3'
je kembali_buku

cmp al,'4'
je lihat_pinjaman

cmp al,'5'
je keluar

jmp menu_salah

; ======================
; LIHAT BUKU
; ======================

lihat_buku:

call tampil_buku

jmp kembali_menu

; ======================
; TAMPIL BUKU + STOK
; ======================

tampil_buku proc

mov dx,offset newline
mov ah,09h
int 21h

mov dx,offset buku1
mov ah,09h
int 21h

mov dx,offset txtStok
mov ah,09h
int 21h

mov dl,stok1
add dl,30h
mov ah,02h
int 21h

mov dx,offset newline
mov ah,09h
int 21h

mov dx,offset buku2
mov ah,09h
int 21h

mov dx,offset txtStok
mov ah,09h
int 21h

mov dl,stok2
add dl,30h
mov ah,02h
int 21h

mov dx,offset newline
mov ah,09h
int 21h

mov dx,offset buku3
mov ah,09h
int 21h

mov dx,offset txtStok
mov ah,09h
int 21h

mov dl,stok3
add dl,30h
mov ah,02h
int 21h

ret

tampil_buku endp
; ======================
; PINJAM BUKU
; ======================


pinjam_buku:

call tampil_buku

mov dx,offset newline
mov ah,09h
int 21h

mov dx,offset pilihBuku
mov ah,09h
int 21h

mov ah,01h
int 21h

cmp al,'1'
je pilih_buku1

cmp al,'2'
je pilih_buku2

cmp al,'3'
je pilih_buku3

jmp menu_salah

pilih_buku1:

cmp jumlahPinjam,3
je batas_pinjam

cmp stok1,0
je stok_habis

dec stok1
mov bl,1
jmp simpan_pinjaman

pilih_buku2:

cmp jumlahPinjam,3
je batas_pinjam

cmp stok2,0
je stok_habis

dec stok2
mov bl,2
jmp simpan_pinjaman

pilih_buku3:

cmp jumlahPinjam,3
je batas_pinjam

cmp stok3,0
je stok_habis

dec stok3
mov bl,3

simpan_pinjaman:

cmp slotPinjam1,0
je simpan1

cmp slotPinjam2,0
je simpan2

cmp slotPinjam3,0
je simpan3

jmp batas_pinjam

simpan1:
mov slotPinjam1,bl
inc jumlahPinjam
jmp sukses_pinjam

simpan2:
mov slotPinjam2,bl
inc jumlahPinjam
jmp sukses_pinjam

simpan3:
mov slotPinjam3,bl
inc jumlahPinjam
jmp sukses_pinjam

batas_pinjam:

mov dx,offset msgMaxPinjam
mov ah,09h
int 21h
jmp kembali_menu

stok_habis:

mov dx,offset msgHabis
mov ah,09h
int 21h
jmp kembali_menu

sukses_pinjam:

mov dx,offset msgPinjam
mov ah,09h
int 21h
jmp kembali_menu
; ======================
; KEMBALIKAN BUKU
; ======================

kembali_buku:

cmp jumlahPinjam,0
je tidak_ada

cmp slotPinjam1,1
jne kp12
inc stok1

kp12:
cmp slotPinjam1,2
jne kp13
inc stok2

kp13:
cmp slotPinjam1,3
jne kp21
inc stok3

kp21:
cmp slotPinjam2,1
jne kp22
inc stok1

kp22:
cmp slotPinjam2,2
jne kp23
inc stok2

kp23:
cmp slotPinjam2,3
jne kp31
inc stok3

kp31:
cmp slotPinjam3,1
jne kp32
inc stok1

kp32:
cmp slotPinjam3,2
jne kp33
inc stok2

kp33:
cmp slotPinjam3,3
jne selesai_kembali
inc stok3

selesai_kembali:

mov slotPinjam1,0
mov slotPinjam2,0
mov slotPinjam3,0
mov jumlahPinjam,0

mov dx,offset msgKembali
mov ah,09h
int 21h

jmp kembali_menu

tidak_ada:

mov dx,offset msgBelum
mov ah,09h
int 21h

jmp kembali_menu

; ======================
; LIHAT PINJAMAN
; ======================

lihat_pinjaman:

cmp jumlahPinjam,0
je belum_pinjam

cmp slotPinjam1,1
jne cek2
mov dx,offset buku1
mov ah,09h
int 21h

cmp slotPinjam1,2
jne cek2
mov dx,offset buku2
mov ah,09h
int 21h

cmp slotPinjam1,3
jne cek2
mov dx,offset buku3
mov ah,09h
int 21h

cek2:

mov dx,offset newline
mov ah,09h
int 21h

cmp slotPinjam2,1
jne cek3
mov dx,offset buku1
mov ah,09h
int 21h

cmp slotPinjam2,2
jne cek3
mov dx,offset buku2
mov ah,09h
int 21h

cmp slotPinjam2,3
jne cek3
mov dx,offset buku3
mov ah,09h
int 21h

cek3:

mov dx,offset newline
mov ah,09h
int 21h

cmp slotPinjam3,1
jne selesai_lihat
mov dx,offset buku1
mov ah,09h
int 21h

cmp slotPinjam3,2
jne selesai_lihat
mov dx,offset buku2
mov ah,09h
int 21h

cmp slotPinjam3,3
jne selesai_lihat
mov dx,offset buku3
mov ah,09h
int 21h

selesai_lihat:
jmp kembali_menu

belum_pinjam:

mov dx,offset msgBelum
mov ah,09h
int 21h

jmp kembali_menu

; ======================
; MENU SALAH
; ======================

menu_salah:

mov dx,offset msgSalah
mov ah,09h
int 21h

jmp kembali_menu

; ======================
; KEMBALI MENU
; ======================

kembali_menu:

mov dx,offset newline
mov ah,09h
int 21h

jmp menu_utama

; ======================
; KELUAR
; ======================

keluar:

mov dx,offset msgKeluar
mov ah,09h
int 21h

mov ah,4Ch
int 21h

; ======================
; INPUT STRING
; ======================

input_string proc

mov bx,si

ulang_input:

mov ah,01h
int 21h

cmp al,13
je selesai_input

mov [bx],al
inc bx

jmp ulang_input

selesai_input:

mov byte ptr [bx],'$'
ret

input_string endp

; ======================
; COMPARE STRING
; ======================

compare_string proc

ulang_banding:

mov al,[si]

cmp al,[di]
jne tidak_sama

cmp al,'$'
je sama

inc si
inc di

jmp ulang_banding

sama:
mov al,1
ret

tidak_sama:
mov al,0
ret

compare_string endp