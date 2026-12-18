import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "164",
  "slug": "mkt-pr-press-release-vietnam",
  "title": "Viết Thông cáo báo chí và bài PR chuẩn truyền thông Việt Nam",
  "description": "Soạn thảo Thông cáo báo chí (Press Release) và bài PR đăng báo điện tử/tạp chí tại Việt Nam theo chuẩn mực báo chí, đảm bảo tính thời sự, cấu trúc kim tự tháp ngược và tuân thủ Luật Báo chí, Luật Quảng cáo.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sự kiện / Thông tin công bố",
      "detail": "Sự kiện gì, diễn ra khi nào, ở đâu, các bên tham gia và ý nghĩa đối với thị trường/người tiêu dùng."
    },
    {
      "field": "Loại tài liệu",
      "detail": "Thông cáo báo chí (gửi phóng viên tự biên tập) hay Bài PR đăng trọn gói (Advertorial)."
    },
    {
      "field": "Phát ngôn lãnh đạo (Quotes)",
      "detail": "Họ tên, chức danh chính xác của người phát ngôn và thông điệp cốt lõi muốn nhấn mạnh."
    },
    {
      "field": "Tư liệu đính kèm (Boilerplate & Media Kit)",
      "detail": "Đoạn giới thiệu chuẩn về doanh nghiệp (About Us), số liệu xác thực, ảnh/video chất lượng cao."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định Góc độ báo chí (News Hook) và Loại bỏ văn phong quảng cáo",
      "actions": [
        "Tìm điểm mới, tính thời sự hoặc lợi ích xã hội/ngành hàng của sự kiện thay vì viết như tờ rơi bán hàng.",
        "Loại bỏ các tính từ cảm tính ('siêu phẩm', 'đỉnh cao', 'số 1 thế giới') mà thay bằng dữ kiện, con số và chứng nhận kiểm chứng được."
      ]
    },
    {
      "stepTitle": "Soạn Tiêu đề và Đoạn mở đầu (Lead) theo chuẩn 5W1H",
      "actions": [
        "Viết tiêu đề báo chí khách quan, hàm súc (10-16 từ), nêu bật sự kiện chính hoặc con số ấn tượng nhất.",
        "Viết đoạn Lead (50-80 từ) trả lời ngay: Ai (Who) - Làm gì (What) - Khi nào (When) - Ở đâu (Where) - Tại sao quan trọng (Why)."
      ]
    },
    {
      "stepTitle": "Triển khai Thân bài theo Kim tự tháp ngược và Chèn Phát ngôn",
      "actions": [
        "Sắp xếp thông tin theo thứ tự giảm dần mức độ quan trọng: Chi tiết cốt lõi -> Bối cảnh/Số liệu thị trường -> Chi tiết bổ sung.",
        "Chèn 1-2 đoạn trích dẫn nguyên văn (Quote) của lãnh đạo doanh nghiệp hoặc đối tác để tạo chiều sâu quan điểm và tính xác thực."
      ]
    },
    {
      "stepTitle": "Hoàn thiện phần Giới thiệu doanh nghiệp (Boilerplate) và Đầu mối liên hệ",
      "actions": [
        "Đặt đoạn Boilerplate ngắn gọn (80-100 từ) mô tả lịch sử, quy mô và lĩnh vực của doanh nghiệp ở cuối thông cáo.",
        "Ghi rõ thông tin đầu mối truyền thông (Media Contact: Tên, Chức vụ, Email, Điện thoại liên hệ báo chí) và dấu hiệu kết thúc `###` (với Thông cáo báo chí)."
      ]
    },
    {
      "stepTitle": "Kiểm tra pháp lý và Chuẩn bị Bộ Media Kit đi kèm",
      "actions": [
        "Rà soát tính chính xác của tên cơ quan, chức danh đối tác, số liệu tài chính và các tuyên bố tuân thủ Luật Quảng cáo 2026.",
        "Đóng gói kèm 3-5 ảnh sự kiện/sản phẩm độ phân giải cao có chú thích ảnh (Caption) rõ ràng."
      ]
    }
  ],
  "rules": [
    "Cấu trúc Chuẩn Thông cáo báo chí Việt Nam: Nhãn [THÔNG CÁO BÁO CHÍ] + Địa danh, Ngày tháng -> Tiêu đề + Sa-pô (Lead 5W1H) -> Thân bài + Quote -> Boilerplate (Về chúng tôi) -> Thông tin liên hệ báo chí.",
    "Quy tắc Khách quan Ngôi thứ ba: Toàn bộ Thông cáo báo chí viết ở ngôi thứ ba ('Công ty X công bố...', 'Theo ông A...'), tuyệt đối không dùng 'chúng tôi' trừ phần Quote.",
    "Độ dài chuẩn: Thông cáo báo chí 400-600 từ (gọn trong 1-1.5 trang A4); Bài PR chuyên sâu 800-1.200 từ."
  ],
  "pitfalls": [
    "Viết Thông cáo báo chí nhưng dùng văn phong tự khen, chèn dày đặc CTA mua hàng khiến tòa soạn từ chối đăng hoặc sửa nát bài.",
    "Đoạn Lead mở đầu dài dòng kể chuyện triết lý mà mãi đoạn thứ 3 mới nói sự kiện là gì.",
    "Ghi sai chức danh đối tác hoặc đưa số liệu chưa được phép công bố ra công chúng."
  ],
  "checklist": [
    "Bản Thông cáo báo chí hoặc Bài PR hoàn chỉnh đúng chuẩn báo chí Việt Nam.",
    "2-3 phương án Tiêu đề + Sa-pô phù hợp từng nhóm báo (Kinh tế, Công nghệ, Đời sống).",
    "Đoạn Boilerplate chuẩn hóa và Bộ chú thích ảnh (Photo Captions).",
    "Checklist rà soát tính khách quan, chức danh và tuân thủ Luật Báo chí / Luật Quảng cáo."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
