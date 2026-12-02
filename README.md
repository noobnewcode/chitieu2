# Finora 0.4 — bản thử nghiệm

## Chạy trên Mac
Cài Node.js 22, mở Terminal trong thư mục này, chạy `npm install` rồi `npm run dev`. Chọn Trải nghiệm demo. `npm run build` tạo dist.

## Supabase
Tạo project, chạy supabase/001_auth.sql và 002_finance.sql lần lượt (chỉ chạy 001 nếu chưa tạo bảng). Sao chép .env.example thành .env.local, điền URL và anon/publishable key. Không dùng service role key. Cấu hình Authentication > URL Configuration với URL HTTPS triển khai và redirect URL tương ứng.

## Vercel
Đưa mã nguồn lên repository riêng GitHub (không đưa .env.local). Import repository vào Vercel, framework Vite, build npm run build, output dist. Thêm hai biến môi trường VITE_SUPABASE_URL và VITE_SUPABASE_ANON_KEY nếu cần tài khoản thật. Deploy. Demo không cần biến môi trường.

## Điện thoại
Mở URL HTTPS bằng Safari trên iPhone, Chia sẻ > Thêm vào MH chính > Thêm. Android Chrome: menu > Cài đặt ứng dụng hoặc Thêm vào màn hình chính.

## Giới hạn
Chưa build/test do không có thư viện npm trong môi trường. Đây là prototype, không phải bản production. Dữ liệu nghiệp vụ lưu JSONB theo user với RLS, chưa phải schema quan hệ đã thiết kế; ghi đồng thời có thể ghi đè. Nhắc nhở chỉ khi trang nghiệp vụ mở; chưa có push nền hay lặp hóa đơn tự động. Chưa có offline cache, chuyển tiền, kiểm tra số dư ví khi nạp tiết kiệm, upload ảnh, quy đổi USD, Excel xlsx, hay lịch sử nạp/rút. Demo lưu trên thiết bị, không đồng bộ. Không nhập dữ liệu tài chính nhạy cảm trước khi kiểm thử bảo mật và sao lưu.
