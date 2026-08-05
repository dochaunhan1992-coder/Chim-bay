# Chim Bay 🐦 — Game Android (Flappy)

Game arcade phản xạ: chạm màn hình để chim bay lên, né các ống. Bay càng xa điểm càng cao.
Toàn bộ game là một trang HTML5 nằm trong `app/src/main/assets/index.html`, chạy bên trong một `WebView` Android — nhẹ, không cần internet khi chơi.

---

## Cách lấy file APK (KHÔNG cần cài gì trên máy) — dùng GitHub Actions

Đây là cách dễ nhất. GitHub sẽ tự build APK giúp bạn miễn phí.

1. Tạo một tài khoản GitHub (nếu chưa có) tại https://github.com
2. Tạo một repository mới (New repository), ví dụ tên `chim-bay`.
3. Tải toàn bộ thư mục dự án này lên repo đó:
   - Cách nhanh: trên trang repo mới, bấm **"uploading an existing file"**, kéo–thả tất cả file/thư mục trong dự án vào, rồi **Commit**.
4. Vào tab **Actions** của repo → chọn workflow **"Build APK"** → bấm **"Run workflow"**.
   (Nếu bạn vừa commit lên nhánh `main`/`master`, nó sẽ tự chạy luôn.)
5. Chờ khoảng 2–4 phút. Khi dấu ✓ xanh xuất hiện, bấm vào lần chạy đó → kéo xuống mục **Artifacts** → tải **`ChimBay-apk`**.
6. Giải nén, bên trong có **`app-debug.apk`**. Chép sang điện thoại và cài (xem phần "Cài đặt" bên dưới).

---

## Cách build bằng Android Studio (nếu bạn có sẵn)

1. Mở Android Studio → **Open** → chọn thư mục dự án này.
2. Chờ Gradle đồng bộ (lần đầu sẽ tải SDK/thư viện — cần internet).
3. Menu **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
4. Khi xong, bấm **locate** để tìm file `app-debug.apk`.

Hoặc bằng dòng lệnh (đã cài Android SDK + đặt biến ANDROID_HOME):

```bash
gradle assembleDebug     # hoặc ./gradlew assembleDebug nếu có gradle wrapper
# file nằm ở: app/build/outputs/apk/debug/app-debug.apk
```

---

## Cài APK lên điện thoại Android

1. Chép `app-debug.apk` vào điện thoại (qua USB, Google Drive, Zalo, v.v.).
2. Mở file trên điện thoại. Lần đầu Android sẽ hỏi cho phép **"Cài ứng dụng không rõ nguồn gốc"** → bật cho phép.
3. Bấm **Cài đặt** → mở app **Chim Bay** và chơi!

> Đây là bản **debug** (chưa ký release, chưa tối ưu) — hoàn hảo để tự chơi và chia sẻ.
> Muốn đưa lên Google Play thì cần ký bằng keystore release; mình có thể hướng dẫn thêm.

---

## Muốn chỉnh game?

Chỉ cần sửa file `app/src/main/assets/index.html` (HTML/JS thuần).
Ví dụ độ khó nằm ở các hằng số đầu phần `<script>`: `GRAV` (trọng lực), `GAP` (độ rộng khe), `SPEED` (tốc độ ống).
