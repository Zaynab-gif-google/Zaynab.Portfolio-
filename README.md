# Zaynab M. El-Rumaihi — Professional Portfolio & Online CV

موقع بورتفوليو مهني وسيرة ذاتية إلكترونية (Professional Portfolio & Online CV) يعرض الهوية المهنية، الخدمات، المهارات، ونماذج الأعمال المعتمدة باللغتين العربية والإنجليزية.

## محتويات المشروع

- `assets/profile.jpg` — الصورة الشخصية الأصلية المستخرجة من ملف السيرة الذاتية (CV).
- `index.html` — الصفحة الرئيسية للبورتفوليو والسيرة الذاتية (واجهة احترافية نظيفة للزوار دون أي زر أو إشارة للوحة تحكم إدارية).
- `config.js` — ملف إعدادات الاتصال بـ Supabase (يُحتفظ به دون تعديل).
- `admin.html` — صفحة الإدارة الخاصة بالمالكة (مخفية عن الزوار، ويمكن الوصول إليها فقط عبر الرابط المباشر `/admin.html` عند الحاجة).
- `supabase_schema.sql` — مخطط قاعدة البيانات في Supabase.
- `files/` — مجلد نماذج الأعمال والسير الذاتية (12 ملفًا أصليًا: DOCX, PPTX, XLSX, PDF).

## الخدمات المعروضة

- Arabic ↔ English Translation
- Linguistic Proofreading & Editing
- Document Formatting
- Academic Research Formatting
- PowerPoint Presentations
- Microsoft Word, Excel & EndNote
- CAT Tools for Translation

## طريقة استبدال الملفات على GitHub وتحديث Vercel تلقائيًا

لا حاجة لإنشاء Repository جديد:

1. افتح المستودع (Repository) الحالي لموقعك على GitHub.
2. تأكد أنك على فرع `main`.
3. اضغط **Add file** ← **Upload files**.
4. ارفع الملفات المحدثة (`index.html` و `README.md`) مع الإبقاء على `admin.html` و `config.js` و `supabase_schema.sql` ومجلد `files/` كما هي.
5. اختر **Commit directly to the `main` branch** ثم اضغط **Commit changes**.
6. سيقوم **Vercel** تلقائيًا باكتشاف التحديث وبناء النسخة الجديدة ونشرها خلال ثوانٍ.

---

© Zaynab M. El-Rumaihi
