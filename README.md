# Weather App

## تشغيل المشروع
1. افتح فولدر المشروع في terminal.
2. نفّذ مرة واحدة لتوليد فولدرات المنصات (android / ios / web):
   `flutter create . --platforms=android,ios,web`
3. `flutter pub get`
4. `flutter run`

> لو هتبني APK نسخة release: أضف السطر ده في `android/app/src/main/AndroidManifest.xml` فوق وسم `<application`:
> `<uses-permission android:name="android.permission.INTERNET"/>`

الـ API: Open-Meteo (مجاني وبدون مفتاح).
