# Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-pr-press-release-vietnam` | **Giấy phép:** MIT

Soạn thảo Thông cáo báo chí (Press Release) và bài PR đăng báo điện tử/tạp chí tại Việt Nam theo chuẩn mực báo chí, đảm bảo tính thời sự, cấu trúc kim tự tháp ngược và tuân thủ Luật Báo chí, Luật Quảng cáo.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp tổ chức họp báo, công bố sản phẩm mới, ký kết hợp tác chiến lược, nhận giải thưởng hoặc công bố báo cáo tài chính/CSR.
- Cần gửi thông tin chính thống tới các cơ quan báo chí để đăng tin tức khách quan hoặc đặt bài PR chuyên sâu.
- Cần kiểm soát thông điệp phát ngôn chính thức của lãnh đạo trước khi phát hành ra công chúng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-pr-press-release-vietnam` để thực hiện: Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Báo chí 2016 (quy định về cung cấp thông tin cho báo chí, phản hồi thông tin và trích dẫn phát ngôn).
- Luật Quảng cáo 2012 và Luật sửa đổi 75/2025/QH15 (yêu cầu phân biệt rõ nội dung thông tin báo chí và nội dung quảng cáo/tài trợ, không dùng từ ngữ thổi phồng sai sự thật).
- Chuẩn viết báo quốc tế & Việt Nam: Cấu trúc Kim tự tháp ngược (Inverted Pyramid) và quy tắc 5W1H.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sự kiện / Thông tin công bố** | Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham gia và ý nghĩa đối với thị trường/người tiêu dùng. |
| **Loại tài liệu** | Thông cáo báo chí (gửi phóng viên tự biên tập) hay Bài PR đăng trọn gói (Advertorial). |
| **Phát ngôn lãnh đạo (Quotes)** | Họ tên, chức danh chính xác của người phát ngôn và thông điệp cốt lõi muốn nhấn mạnh. |
| **Tư liệu đính kèm (Boilerplate & Media Kit)** | Đoạn giới thiệu chuẩn về doanh nghiệp (About Us), số liệu xác thực, ảnh/video chất lượng cao. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sự kiện / Thông tin công bố": "<Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham>",
  "Loại tài liệu": "<Thông cáo báo chí (gửi phóng viên tự biên tập) h>",
  "Phát ngôn lãnh đạo (Quotes)": "<Họ tên, chức danh chính xác của người phát ngôn >",
  "Tư liệu đính kèm (Boilerplate & Media Kit)": "<Đoạn giới thiệu chuẩn về doanh nghiệp (About Us)>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định Góc độ báo chí (News Hook) và Loại bỏ văn phong quảng cáo
  - Tìm điểm mới, tính thời sự hoặc lợi ích xã hội/ngành hàng của sự kiện thay vì viết như tờ rơi bán hàng.
  - Loại bỏ các tính từ cảm tính ('siêu phẩm', 'đỉnh cao', 'số 1 thế giới') mà thay bằng dữ kiện, con số và chứng nhận kiểm chứng được.

### Bước 2: Soạn Tiêu đề và Đoạn mở đầu (Lead) theo chuẩn 5W1H
  - Viết tiêu đề báo chí khách quan, hàm súc (10-16 từ), nêu bật sự kiện chính hoặc con số ấn tượng nhất.
  - Viết đoạn Lead (50-80 từ) trả lời ngay: Ai (Who) - Làm gì (What) - Khi nào (When) - Ở đâu (Where) - Tại sao quan trọng (Why).

### Bước 3: Triển khai Thân bài theo Kim tự tháp ngược và Chèn Phát ngôn
  - Sắp xếp thông tin theo thứ tự giảm dần mức độ quan trọng: Chi tiết cốt lõi -> Bối cảnh/Số liệu thị trường -> Chi tiết bổ sung.
  - Chèn 1-2 đoạn trích dẫn nguyên văn (Quote) của lãnh đạo doanh nghiệp hoặc đối tác để tạo chiều sâu quan điểm và tính xác thực.

### Bước 4: Hoàn thiện phần Giới thiệu doanh nghiệp (Boilerplate) và Đầu mối liên hệ
  - Đặt đoạn Boilerplate ngắn gọn (80-100 từ) mô tả lịch sử, quy mô và lĩnh vực của doanh nghiệp ở cuối thông cáo.
  - Ghi rõ thông tin đầu mối truyền thông (Media Contact: Tên, Chức vụ, Email, Điện thoại liên hệ báo chí) và dấu hiệu kết thúc `###` (với Thông cáo báo chí).

### Bước 5: Kiểm tra pháp lý và Chuẩn bị Bộ Media Kit đi kèm
  - Rà soát tính chính xác của tên cơ quan, chức danh đối tác, số liệu tài chính và các tuyên bố tuân thủ Luật Quảng cáo 2026.
  - Đóng gói kèm 3-5 ảnh sự kiện/sản phẩm độ phân giải cao có chú thích ảnh (Caption) rõ ràng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Cấu trúc Chuẩn Thông cáo báo chí Việt Nam: Nhãn [THÔNG CÁO BÁO CHÍ] + Địa danh, Ngày tháng -> Tiêu đề + Sa-pô (Lead 5W1H) -> Thân bài + Quote -> Boilerplate (Về chúng tôi) -> Thông tin liên hệ báo chí.
- Quy tắc Khách quan Ngôi thứ ba: Toàn bộ Thông cáo báo chí viết ở ngôi thứ ba ('Công ty X công bố...', 'Theo ông A...'), tuyệt đối không dùng 'chúng tôi' trừ phần Quote.
- Độ dài chuẩn: Thông cáo báo chí 400-600 từ (gọn trong 1-1.5 trang A4); Bài PR chuyên sâu 800-1.200 từ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Viết Thông cáo báo chí nhưng dùng văn phong tự khen, chèn dày đặc CTA mua hàng khiến tòa soạn từ chối đăng hoặc sửa nát bài.
- [!] Đoạn Lead mở đầu dài dòng kể chuyện triết lý mà mãi đoạn thứ 3 mới nói sự kiện là gì.
- [!] Ghi sai chức danh đối tác hoặc đưa số liệu chưa được phép công bố ra công chúng.

### Checklist đầu ra bắt buộc
- [ ] Bản Thông cáo báo chí hoặc Bài PR hoàn chỉnh đúng chuẩn báo chí Việt Nam.
- [ ] 2-3 phương án Tiêu đề + Sa-pô phù hợp từng nhóm báo (Kinh tế, Công nghệ, Đời sống).
- [ ] Đoạn Boilerplate chuẩn hóa và Bộ chú thích ảnh (Photo Captions).
- [ ] Checklist rà soát tính khách quan, chức danh và tuân thủ Luật Báo chí / Luật Quảng cáo.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-pr-press-release-vietnam.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-pr-press-release-vietnam` (Windows) hoặc `~/.gemini/config/plugins/mkt-pr-press-release-vietnam` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-pr-press-release-vietnam/` vào `.agents/skills/mkt-pr-press-release-vietnam` hoặc `.claude/skills/mkt-pr-press-release-vietnam`.

### Cấu trúc tệp trong Repository
```text
mkt-pr-press-release-vietnam/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-pr-press-release-vietnam/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
