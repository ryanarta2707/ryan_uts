@echo off
echo ==================================================
echo      SETUP PROJECT MYSHOP MINI (STREET FOOD)
echo ==================================================

REM 1. Membuat Folder
echo [+] Membuat folder 'lib/models'...
if not exist "lib\models" mkdir "lib\models"

echo [+] Membuat folder 'lib/screens'...
if not exist "lib\screens" mkdir "lib\screens"

REM 2. Membuat File Kosong
echo [+] Membuat file kosong...
type nul > lib\main.dart
type nul > lib\models\data_models.dart
type nul > lib\screens\home_screen.dart
type nul > lib\screens\product_list.dart
type nul > lib\screens\product_detail.dart

echo ==================================================
echo [OK] Struktur folder dan file berhasil dibuat!
echo --------------------------------------------------
echo Silakan COPY & PASTE kode di bawah ini ke file masing-masing.
echo ==================================================
pause