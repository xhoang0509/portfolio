# EmailJS Setup Guide

Để form liên hệ có thể gửi email, bạn cần setup EmailJS. Làm theo các bước sau:

## Bước 1: Tạo tài khoản EmailJS

1. Truy cập [EmailJS.com](https://www.emailjs.com/)
2. Đăng ký tài khoản miễn phí (Free tier: 200 emails/tháng)

## Bước 2: Tạo Email Service

1. Đăng nhập vào EmailJS Dashboard
2. Vào **Email Services** → Click **Add New Service**
3. Chọn **Gmail** (hoặc email service bạn muốn dùng)
4. Kết nối Gmail account của bạn (xhoang0509@gmail.com)
5. Copy **Service ID** (ví dụ: `service_xyz123`)

## Bước 3: Tạo Email Template

1. Vào **Email Templates** → Click **Create New Template**
2. Paste template sau vào editor:

```
Subject: New Contact from {{from_name}} - {{subject}}

From: {{from_name}}
Email: {{from_email}}
Subject: {{subject}}

Message:
{{message}}

---
This email was sent from your portfolio contact form.
```

3. **Template Variables** cần có:
   - `from_name`
   - `from_email`
   - `subject`
   - `message`
   - `to_email`

4. Copy **Template ID** (ví dụ: `template_abc456`)

## Bước 4: Lấy Public Key

1. Vào **Account** → **General**
2. Copy **Public Key** (ví dụ: `user_DEF789xyz`)

## Bước 5: Cập nhật Code

Mở file `src/components/Contact/Contact.js` và thay thế:

```javascript
const result = await emailjs.send(
  'YOUR_SERVICE_ID',      // Thay bằng Service ID của bạn
  'YOUR_TEMPLATE_ID',     // Thay bằng Template ID của bạn
  {
    from_name: formData.name,
    from_email: formData.email,
    subject: formData.title,
    message: formData.message,
    to_email: 'xhoang0509@gmail.com'
  },
  'YOUR_PUBLIC_KEY'       // Thay bằng Public Key của bạn
);
```

### Ví dụ:

```javascript
const result = await emailjs.send(
  'service_abc123',
  'template_xyz456',
  {
    from_name: formData.name,
    from_email: formData.email,
    subject: formData.title,
    message: formData.message,
    to_email: 'xhoang0509@gmail.com'
  },
  'user_DEF789'
);
```

## Bước 6: Test Form

1. Chạy `npm start`
2. Vào trang Contact
3. Điền form và gửi
4. Kiểm tra email xhoang0509@gmail.com

## Lưu ý

- **Free tier**: 200 emails/tháng
- Nếu cần nhiều hơn, nâng cấp lên plan có phí
- EmailJS không lưu trữ dữ liệu form, chỉ gửi email
- Có thể add spam protection (reCAPTCHA) nếu cần

## Troubleshooting

### Lỗi 403 Forbidden
- Kiểm tra lại Public Key
- Kiểm tra domain đã được whitelist trong EmailJS settings

### Email không đến
- Kiểm tra spam folder
- Kiểm tra Template ID
- Kiểm tra Service đã kết nối đúng email

### Lỗi CORS
- EmailJS xử lý CORS, không cần config thêm
- Nếu vẫn lỗi, kiểm tra allowed origins trong EmailJS dashboard

---

## Alternative: Sử dụng Backend API

Nếu không muốn dùng EmailJS, bạn có thể:

1. Tạo backend API (Node.js + Express)
2. Sử dụng Nodemailer để gửi email
3. Deploy backend lên Heroku/Vercel
4. Gọi API từ React form

Nhưng EmailJS đơn giản và miễn phí hơn cho use case này!

