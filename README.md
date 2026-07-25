# ⏰ Remo

**Remo** adalah aplikasi manajemen tugas (*task management app*) berbasis iOS yang dirancang untuk mengatasi masalah kelupaan dan penundaan pekerjaan. Remo tidak hanya mencatat tugas, tetapi juga memberikan **pengingat sebelum waktu tenggat**, memicu **alarm saat tenggat waktu tiba**, dan terus mengirimkan **notifikasi berkala** secara konsisten jika tugas tersebut belum diselesaikan.

---

## 🎯 Tujuan Aplikasi

- Memastikan pengguna **tidak pernah melewatkan *deadline*** penting.
- Memberikan **kesadaran (*awareness*) bertahap** melalui pengingat pra-tenggat waktu.
- Mendorong **penyelesaian tugas secara tepat waktu** lewat sistem alarm dan notifikasi berulang yang persisten.

---

## ✨ Fitur Utama

### 🔔 Pengingat Pra-Tenggat (*Pre-Due Reminder*)
- Memberikan notifikasi awal beberapa saat sebelum waktu tenggat tiba.
- Membantu pengguna bersiap-siap dan mengalokasikan waktu untuk menyelesaikan tugas.

### 🚨 Alarm Tenggat Waktu (*Due Time Alarm*)
- Memicu peringatan/alarm otomatis tepat saat waktu tenggat (*due time*) tercapai.
- Memberikan sinyal yang jelas dan tegas bahwa tugas harus segera ditangani.

### 🔁 Notifikasi Berkala (*Persistent Recurring Notifications*)
- Mengirimkan push notification secara periodik jika tugas belum ditandai selesai (*completed*).
- Mencegah tugas terabaikan begitu saja setelah alarm utama mati.

### 📋 Manajemen Tugas (*Task Management*)
- Buat, edit, dan hapus daftar tugas dengan antarmuka iOS yang modern dan intuitif.
- Atur tanggal dan waktu tenggat (*due date & time*) sesuai kebutuhan.
- Tandai tugas sebagai **Selesai** untuk langsung menghentikan semua jadwal notifikasi dan alarm terkait.

---

## 🧱 Arsitektur & Teknologi

### Framework & UI
- **SwiftUI** → pemuatan antarmuka (*user interface*) yang deklaratif dan responsif

### Persistence & Storage
- **SwiftData** → penyimpanan data tugas secara lokal pada perangkat dengan performa tinggi

---

## 🚀 Alur Penggunaan Singkat

1. Pengguna membuka aplikasi Remo dan menambahkan tugas baru.
2. Menentukan judul tugas beserta *due time*.
3. Aplikasi menyimpan data tugas menggunakan **SwiftData** dan menjadwalkan notifikasi lokal.
4. Pengguna menerima pengingat beberapa waktu sebelum tenggat.
5. Alarm / notifikasi utama berbunyi saat tenggat waktu tiba.
6. Notifikasi berkala akan terus dikirimkan secara periodik hingga tugas ditandai selesai.
7. Pengguna menandai tugas sebagai **Selesai** (*Complete*) untuk menghapus jadwal notifikasi tersisa.

---

## ⚠️ Catatan Penting

- Semua data disimpan secara lokal di dalam perangkat menggunakan **SwiftData** sehingga aplikasi dapat berjalan sepenuhnya secara *offline*.

---

## 👨‍💻 Pengembang

**Nama:** _Muhammad Syukron Jazila_  
**Institusi:** _Universitas Sumatera Utara_  

---

## 📄 Lisensi

[MIT](https://choosealicense.com/licenses/mit/)
