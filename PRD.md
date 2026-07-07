# Product Requirements Document (PRD) - PuncakID

## Product Goal
Aplikasi mobile pendakian gunung berbasis Flutter untuk memenuhi standar UAS Pemrograman Mobile (Universitas Pendidikan Ganesha). Aplikasi harus memiliki arsitektur yang bersih, pemisahan UI dan logika, serta siap dihubungkan dengan API eksternal.

## Core Features (Exam Requirements)
1. **Widget Rendering**: UI yang bersih, responsif, dan konsisten (Dark Mode).
2. **Navigation & Routing**: Perpindahan mulus antar 6 halaman utama.
3. **Network & Data Fetching**: Mampu mengambil data post dari REST API (Laravel/MySQL).
4. **Sensor Usage (Camera)**: Mampu membuka sensor kamera dan mengunggah foto ke server.

## Target Architecture
- Frontend: Flutter (Dart)
- Backend: Laravel API (via Ngrok)
- State & Logic: Manual implementation (No AI generation for business logic, UI only).