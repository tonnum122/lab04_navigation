# Lab L4 · Task navigation

แอป Flutter สำหรับวิชา COE67-332 มีสามหน้าจอ ใช้ `Navigator.push` และ `Navigator.pop` เพื่อส่งข้อมูลไปกลับ โดย `HomeScreen` เก็บรายการงานไว้ใน State

| Story | การใช้งาน | ผลที่ Home ได้รับ |
|---|---|---|
| S1 | เปิดแอป | แสดง Read T4 notes สถานะ Open |
| S2 | กด + พิมพ์ชื่องาน แล้วกด Enter | Add คืน `Task` ใหม่ ถ้าชื่อว่างหลัง `trim()` จะอยู่ที่ Add ต่อ |
| S3 | แตะงานเพื่อเปิด Detail แล้วกด Mark done | Detail รับ `Task` ผ่าน constructor และคืน `true` ให้ Home เปลี่ยนแถวนั้นเป็น Done |
| S4 | กด Back จาก Add หรือ Detail | ได้ `null` รายการและสถานะเดิมยังอยู่ |

## ทดลองผ่านเว็บ

ใช้ Flutter SDK ที่มี Dart 3.9 ขึ้นไป จากโฟลเดอร์โปรเจกต์ให้รัน

```sh
flutter pub get
flutter test
flutter run -d chrome
```

## ทดลอง lifecycle บน Android

หลัง clone ให้สร้างไฟล์แพลตฟอร์ม Android ในเครื่อง แล้วเปิด emulator และรันคำสั่งต่อไปนี้จากโฟลเดอร์โปรเจกต์

```sh
flutter create --platforms=android --project-name lab04_navigation --empty .
flutter run
```

แตะแถวงาน กดปุ่ม Home ของ Android กลับเข้าแอป แล้วกด Back จาก Detail สังเกตข้อความใน Debug Console

```text
Detail: initState
App: paused
Detail: dispose
```

ข้อมูลเก็บในหน่วยความจำระหว่างใช้แอป เมื่อเริ่มโปรเซสใหม่ รายการจะกลับเป็นค่าเริ่มต้น

## การทดสอบ

`test/widget_test.dart` มี 11 กรณี ครอบคลุมชุดทดสอบจาก starter ทั้ง 7 ข้อ และเพิ่มการตัดช่องว่างรอบชื่อ การเลือกงานชื่อซ้ำ การยกเลิกหลังพิมพ์ข้อความ และการแสดงรหัสบนหน้าจอแคบ
