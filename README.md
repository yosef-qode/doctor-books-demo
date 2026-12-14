# منصة المحاضرات — نموذج Phase 0 (UI فقط)

نموذج تجريبي لواجهة تطبيق منصة محاضرات فيديو، مبني بـ Flutter. بيانات وهمية بالكامل،
مفيش باك إند ولا دفع حقيقي.

- **الويب (يفتح على الموبايل):** https://yosef-qode.github.io/doctor-books-demo/
- **APK للأندرويد:** من صفحة الإصدارات — https://github.com/yosef-qode/doctor-books-demo/releases/latest

> الريبو ده كان فيه نموذج مكتبة الدكتور قبل كده. النسخة القديمة لسه موجودة في تاريخ الجِت
> (كوميت `Doctor books demo site`)، واللي بيتنشر على Pages دلوقتي هو تطبيق منصة المحاضرات.

## الشاشات

| الرابط | الشاشة |
| --- | --- |
| `/#/login` | تسجيل الدخول |
| `/#/home` | الرئيسية |
| `/#/subjects` | المواد |
| `/#/subjects/physics` | تفاصيل مادة |
| `/#/player/phy-1` | المشغّل (شكل فقط) |
| `/#/progress` | تقدمي |
| `/#/subscription` | الاشتراك |
| `/#/account` | حسابي |

كل شاشة ليها لينك مباشر، وزيها باراميترين للتجربة:

- `?state=empty` أو `?state=error` أو `?state=loading` — يعرض حالة الفراغ أو الخطأ أو التحميل
  (مثال: `/#/subjects?state=error`).
- `?theme=light` — الوضع الفاتح (الافتراضي داكن).

## شكل المشروع

```
app/                 مشروع Flutter (المصدر)
  lib/main.dart      التطبيق والراوتس
  lib/theme/         الثيم في ملف واحد (فاتح + داكن)
  lib/data/          كل البيانات الوهمية في ملف واحد منفصل عن الشاشات
  lib/state/         حالة صغيرة (تحميل / فراغ / خطأ + الوضع الداكن)
  lib/screens/       الشاشات الثمانية
  lib/widgets/       عناصر مشتركة وحالات التحميل/الفراغ/الخطأ
.github/workflows/   بناء الويب ونشره + بناء APK وإرفاقه بالإصدار
```

الملفات اللي في جذر الريبو (`index.html`, `main.dart.js`, `assets/`, ...) هي ناتج بناء
الويب اللي الـ GitHub Actions بيحطه هناك عشان GitHub Pages يخدمه. متعدّلهمش بإيدك.

## التشغيل محليًا

```bash
cd app
flutter pub get
flutter run -d chrome     # أو flutter run على موبايل
flutter build apk --release
```
