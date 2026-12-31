تشغيل المنصة بتسجيل الدخول ولوحة التحكم

1) اعمل حساب مجاني في https://supabase.com ثم New project.
2) من SQL Editor الصق محتوى database.sql كله واضغط Run.
3) من إعدادات المشروع (API) انسخ Project URL و anon public key
   وحطهم في assets/config.js (افتحه بـ Notepad).
4) ارفع الفولدر كله على https://app.netlify.com/drop
5) في Supabase > Authentication > URL Configuration حط رابط موقعك في Site URL.
6) افتح login.html واعمل حسابك، ثم شغل في SQL Editor:
   update profiles set is_admin = true where email = 'بريدك';
7) سجل دخول مرة ثانية، هتدخل لوحة التحكم.

ملاحظة: لا تضع مفتاح service_role أو secret في أي ملف.
