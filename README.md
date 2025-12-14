# 🎵 Offline Music Player (Flutter)

## 📌 Project Description
Offline Music Player là một ứng dụng Android được xây dựng bằng **Flutter** cho phép người dùng:
- Quét và phát các file nhạc `.mp3` có sẵn trong thiết bị
- Phát nhạc offline (không cần Internet)
- Điều khiển nhạc cơ bản với mini player và màn hình Now Playing
- Quản lý playlist cá nhân

Ứng dụng phù hợp để học tập về Flutter, Provider, xử lý quyền truy cập bộ nhớ và phát media trên Android.

---

## ✨ Features
- 📂 Quét toàn bộ nhạc trong bộ nhớ thiết bị
- ▶️ Play / Pause / Next / Previous
- ⏱ Thanh tiến trình bài hát
- 🎧 Mini Player hiển thị ở mọi màn hình
- 📃 Danh sách bài hát
- ❤️ Thêm bài hát vào playlist
- 📝 Tạo playlist mới
- 🔀 Phát ngẫu nhiên (Shuffle)
- 🔁 Lặp bài (Repeat)
- 📱 Giao diện Now Playing hiển thị:
  - Tên bài hát
  - Ca sĩ
  - Album

---

## ⚙️ Setup Instructions

### 1️⃣ Yêu cầu môi trường
- Flutter SDK >= 3.x
- Android Studio hoặc VS Code
- Thiết bị Android thật hoặc Emulator

### 2️⃣ Clone project
```bash
git clone https://github.com/NguyenDuyLam123/offline_music_player_NguuyenDuyLam.git
cd offline_music_player_flutter
```
### 3️⃣ Cài dependency
```
flutter pub get
```

4️⃣ Chạy ứng dụng
flutter run


⚠️ Lưu ý: Ứng dụng chỉ chạy trên Android, chưa hỗ trợ iOS.

📸 Screenshots

📌 Thay ảnh thật của bạn vào thư mục /screenshots/

Screen	Screenshot

![Home / All Songs](image.png)

![Mini Player](image-6.png)
	
![Now Playing](image-1.png)
	
![Playlist](image-2.png)
	
![Create Playlist](image-3.png)

![Setting/dark](image-4.png)

![Setting/light](image-5.png)

🎶 How to Add Music Files for Testing
Cách 1: Copy nhạc thủ công (Khuyến nghị)

Kết nối điện thoại Android với máy tính

Copy file .mp3 vào thư mục:

/Music/


hoặc

/Download/Music/


Mở app → cấp quyền truy cập bộ nhớ → nhạc sẽ tự động hiển thị

Cách 2: Dùng file nhạc mẫu

Bạn có thể tải nhạc miễn phí tại:

https://pixabay.com/music/

https://freepd.com/

https://mixkit.co/free-stock-music/

🛠 Technologies Used

Flutter

Dart

Provider – State Management

just_audio – Audio playback

audio_session

permission_handler

path_provider

🎼 Music Attribution

Ứng dụng không kèm nhạc bản quyền.

Nếu sử dụng nhạc mẫu để demo:

Music from Pixabay / FreePD / Mixkit

Used for educational purposes only

⚠️ Known Limitations

* ❌ Không đọc được nhạc nằm trong app khác (VD: Zing MP3)

* ❌ Không hỗ trợ streaming online

* ❌ Chưa hỗ trợ iOS

* ❌ Album art có thể không hiển thị với một số file nhạc

* ❌ Playlist chưa có chức năng xóa bài

🚀 Future Improvements

🎼 Hiển thị ảnh album từ metadata

🔍 Tìm kiếm bài hát

☁️ Đồng bộ playlist

🎚 Equalizer

📤 Chia sẻ bài hát

🧹 Quản lý file nhạc trong app

👨‍🎓 Author

Name: Nguyễn Duy Lâm

Project: Offline Music Player

Platform: Flutter (Android)


---

# 📁 CÁCH CHUẨN BỊ ẢNH SCREENSHOT

1. Tạo thư mục:


/screenshots


2. Chụp ảnh app:
- all_songs.png
- mini_player.png
- now_playing.png
- playlist.png
- create_playlist.png

3. Commit lại:
```bash
git add screenshots README.md
git commit -m "Add full README and screenshots"
git push
```