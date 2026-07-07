# Guideline & Design System

## Tech Stack & Code Rules
- Framework: Flutter (Dart)
- Gunakan `StatelessWidget` untuk UI statis dan `StatefulWidget` hanya jika ada interaksi lokal.
- JANGAN buat logika HTTP request atau pemanggilan Kamera di dalam UI. Cukup siapkan tombol dan fungsi kosong (dummy function) dengan komentar `// TODO: Implement manual logic here`.

## UI/UX Design System (Strictly Dark Mode)
- **Background**: `#0F172A` (Slate Dark)
- **Surface/Card**: `#1E293B`
- **Primary Action**: `#10B981` (Emerald Green)
- **Text Primary**: `#F8FAFC` (Off-white)
- **Text Secondary**: `#94A3B8` (Gray)

## Typography
- Font: Plus Jakarta Sans (Gunakan Google Fonts package jika memungkinkan, atau fall back ke font sans-serif bawaan yang bersih).
- H1: 24px Bold, H2: 18px SemiBold, Body: 14px Regular.

## Padding & Spacing
- Global Margin: 16px. Border Radius: 12px untuk Card.