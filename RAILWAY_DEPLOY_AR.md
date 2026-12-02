# نشر بوت BOT_PDF5 على Railway

## 1) رفع المشروع
1. ارفع محتويات هذا المجلد إلى مستودع GitHub جديد، أو ارفع ملف ZIP إلى جهازك ثم فك الضغط وارفع المجلد إلى GitHub.
2. من Railway اختر **New Project → Deploy from GitHub Repo** ثم اختر المستودع.
3. سيكتشف Railway ملف Dockerfile ويُنشئ صورة التشغيل تلقائياً. أمر التشغيل مضبوط على `python main.py`؛ لا تحتاج إلى Web Service أو Port لأن البوت يعمل عبر Telegram long polling.

## 2) متغيرات Railway
من الخدمة افتح **Variables** وأضف:

- `BOT_TOKEN` = توكن البوت من BotFather.
- `ADMINS` = أرقام Telegram ID للمشرفين، مفصولة بفواصل إذا تعددوا.
- `FORCED_CHANNEL` = اسم القناة من دون @، إذا كنت تستخدم الاشتراك الإجباري.
- `LOCAL_BOT_API` = `false`
- `USER_API_ENABLED` = `false`
- `PERSIST_DIR` = `/app/storage`

يمكنك إضافة حدود التشغيل الاختيارية:
- `MAX_FILE_SIZE_MB` = `500`
- `MAX_CONCURRENT_JOBS` = `1`
- `MAX_TEMP_DIR_MB` = `1200`
- `MAX_SESSION_TIME` = `600`
- `CLEANUP_INTERVAL` = `300`
- `MAX_FILE_AGE` = `900`
- `MAX_FILES_PER_SESSION` = `20`

## 3) التخزين الدائم (مهم)
من Railway أضف **Volume** إلى الخدمة واجعل Mount Path هو:

`/app/storage`

هذا يحافظ على إحصائيات المستخدمين والقنوات وحالة الصيانة عند إعادة النشر. الملفات المؤقتة التي يرفعها المستخدمون تبقى مؤقتة وتُنظف تلقائياً.

## 4) النشر والتحقق
اضغط Deploy، ثم افتح **Deployments → View Logs**. عند نجاح التشغيل ستظهر رسالة بدء البوت. لا تشغّل أكثر من نسخة واحدة من الخدمة بنفس BOT_TOKEN حتى لا تتعارض جلسات polling.

## ملاحظات مهمة عن حدود Telegram
هذه النسخة تستخدم Telegram Bot API المستضاف لأن خادم Local Bot API غير مضمّن في Railway. لذلك حدود Telegram السحابية تنطبق: تنزيل الملفات عبر Bot API محدود عادةً بـ 20 MB، ورفع الملفات إلى Telegram محدود عادةً بـ 50 MB. إعداد `MAX_FILE_SIZE_MB=500` لا يتجاوز حدود Telegram نفسها؛ رفع الحد لا يجعل الملفات الأكبر قابلة للتنزيل. إذا كنت تحتاج فعلياً إلى معالجة ملفات حتى 500 MB، فستحتاج إلى استضافة Local Telegram Bot API بشكل منفصل وربطه بهذه الخدمة، أو بنية نشر إضافية.

## الأمان
لا ترفع ملف `.env` أو جلسات Telethon إلى GitHub. أضف التوكن وبيانات المشرفين من Railway Variables فقط. لا تفعّل `USER_API_ENABLED` إلا إذا كنت تملك جلسة Telethon وتحتاجها فعلاً.
