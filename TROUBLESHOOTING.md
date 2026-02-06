# دليل حل المشاكل - Troubleshooting Guide

## المشكلة: Categories مش بتظهر

### الأسباب المحتملة والحلول:

#### ✅ 1. Platform._version Error (Web Platform)
**المشكلة:** `Error: Unsupported operation: Platform._version`
**السبب:** بتشغل التطبيق على Web والكود كان بيستخدم IOHttpClientAdapter اللي بيشتغل بس على Mobile
**الحل:** 
- شيلت الـ IOHttpClientAdapter من dio_config.dart
- Dio هيختار الـ adapter المناسب تلقائياً
- للـ Web: بيستخدم BrowserHttpClientAdapter
- للـ Mobile: بيستخدم HttpClientAdapter العادي

**ملحوظة مهمة:**
- لو عايز تشغل على **Android/iOS** → المشروع هيشتغل عادي
- لو عايز تشغل على **Web** → المشروع هيشتغل عادي دلوقتي
- لو عايز تشغل على **كلهم** → استخدم النسخة الجديدة المصلحة

#### ✅ 2. Internet Permission (تم إصلاحها)
**المشكلة:** مفيش صلاحية للإنترنت في Android
**الحل:** أضفت الصلاحيات دي في `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

#### ✅ 3. Error Handling & Debugging (تم تحسينها)
**المشكلة:** مفيش رسائل خطأ واضحة
**الحل:** 
- أضفت print statements في كل مرحلة من الـ API call
- أضفت SnackBar لعرض الأخطاء للمستخدم
- أضفت mounted checks قبل setState

#### ✅ 4. API Response Parsing (تم التأكد منها)
**المشكلة المحتملة:** الـ response مش بيتعمله parse صح
**الحل:** 
- التأكد من إن الـ response هو List
- عمل explicit cast لـ Map<String, dynamic>
- إضافة تفاصيل logging

---

## كيفية تشغيل المشروع:

### 1. تثبيت Dependencies:
```bash
flutter pub get
```

### 2. تشغيل على Android:
```bash
flutter run -d android
```

### 3. تشغيل على iOS:
```bash
flutter run -d ios
```

### 4. تشغيل على Web:
```bash
flutter run -d chrome
```

### 5. إذا استمرت المشكلة:

#### أ) تنظيف المشروع:
```bash
flutter clean
flutter pub get
```

#### ب) إعادة بناء Android:
```bash
cd android
./gradlew clean
cd ..
flutter run -d android
```

#### ج) التحقق من Logs:
شغل الأمر ده وشوف الرسائل اللي بتبدأ بـ 🔵 أو 🔴:
```bash
flutter run -v
```

---

## Debug Messages اللي هتشوفها:

### رسائل النجاح (🔵 و 🟢):
```
🔵 Fetching categories from: https://dummyjson.com/products/categories
🔵 Response status: 200
🔵 Response data type: List<dynamic>
🔵 Categories count: 24
🟢 Successfully loaded 24 categories
```

### رسائل الخطأ (🔴):
```
🔴 Error fetching categories: [تفاصيل الخطأ]
🔴 Stack trace: [تفاصيل المكان]
```

---

## المشاكل الشائعة:

### 1. "Platform._version error"
**السبب:** بتشغل على Web والكود كان مخصص لـ Mobile
**الحل:** النسخة الجديدة بتشتغل على Web و Mobile ✅

### 2. "SocketException: Failed host lookup"
**السبب:** مفيش إنترنت أو الجهاز مش متصل
**الحل:** تأكد من اتصال الإنترنت

### 3. "DioException [connection timeout]"
**السبب:** الاتصال بطيء أو الـ API مش شغال
**الحل:** جرب تاني أو زود الـ timeout في `dio_config.dart`

### 4. "type 'Null' is not a subtype of type 'String'"
**السبب:** البيانات اللي جاية من الـ API فيها null values
**الحل:** الكود بيستخدم `?? ''` عشان يتعامل مع null (تم إصلاحها)

### 5. "CORS error" (على Web فقط)
**السبب:** بعض الـ APIs بتمنع الـ Web من الوصول ليها
**الحل:** 
- dummyjson.com بيسمح بـ CORS، فمفروض مفيش مشكلة
- لو في API تانية، استخدم proxy أو backend

---

## اختيار Platform للتشغيل:

### Android:
```bash
flutter run -d android
```

### iOS (على Mac فقط):
```bash
flutter run -d ios
```

### Web (Chrome):
```bash
flutter run -d chrome
```

### Web (Edge):
```bash
flutter run -d edge
```

### شوف كل الـ devices المتاحة:
```bash
flutter devices
```

---

## للتواصل في حالة استمرار المشكلة:

1. شغل `flutter doctor` وابعتلي النتيجة
2. شغل التطبيق وابعتلي الـ logs الكاملة
3. صور screenshot للخطأ لو موجود
4. قولي بتشغل على إيه (Android / iOS / Web)

---

## ملاحظات مهمة:

- التطبيق بيستخدم API من dummyjson.com (مجاني ومفتوح)
- الصور في `assets/images/` لازم تكون موجودة
- لو عايز تغير الـ API، غير في `lib/network/api_constants.dart`
- التطبيق دلوقتي بيشتغل على Web و Mobile (Android/iOS) ✅
