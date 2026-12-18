# Mobile Banking (Flutter / Dart)

แอปมือถือธนาคารเบื้องต้นสำหรับทดสอบฟรอนท์เอนด์ก่อนเชื่อมต่อ backend ภาษา Golang

สร้างด้วย **Flutter + Dart** ใช้รูปแบบ **Clean Architecture** แยกชั้นชัดเจน (Domain / Data / Application / Presentation) เพื่อให้ง่ายต่อการต่อ API จริงในอนาคตโดยไม่ต้องแก้โค้ดหน้าจอ

---

## สารบัญ

- [เทคโนโลยีที่ใช้](#เทคโนโลยีที่ใช้)
- [โครงสร้างโฟลเดอร์](#โครงสร้างโฟลเดอร์)
- [ตัวอย่างโค้ดแต่ละชั้นและหน้าที่](#ตัวอย่างโค้ดแต่ละชั้นและหน้าที่)
- [บัญชีทดสอบ (Mock)](#บัญชีทดสอบ-mock)
- [วิธีติดตั้งและรัน](#วิธีติดตั้งและรัน)
- [หน้าจอในแอปและการทำงาน](#หน้าจอในแอปและการทำงาน)
- [การเชื่อมต่อ Backend (Golang)](#การเชื่อมต่อ-backend-golang)
- [ธีมสีและดีไซน์](#ธีมสีและดีไซน์)
- [หมายเหตุ](#หมายเหตุ)

---

## เทคโนโลยีที่ใช้

| package | หน้าที่ |
|---------|--------|
| `flutter` | SDK หลักของ Flutter |
| `dio` | HTTP client สำหรับเรียก REST API backend |
| `provider` | จัดการ state (login session, บัญชี, ธุรกรรม) |
| `flutter_secure_storage` | เก็บ access token อย่างปลอดภัยบนมือถือ (Keychain / Keystore) |
| `intl` | ฟอร์แมตวันที่และเงินบาทภาษาไทย (`฿`, `th_TH`) |
| `fluttertoast` | แสดงข้อความแจ้งเตือนแบบ toast |
| `material_ui` / `cupertino_icons` | UI framework และไอคอน |

---

## โครงสร้างโฟลเดอร์

```text
lib/
├── main.dart                              จุดเริ่มต้น + Dependency Injection
├── domain/                                ชั้นธุรกรรม (ไม่พึ่ง Flutter)
│   ├── entities/                          user.dart, account.dart, transaction.dart
│   ├── repositories/                      auth_repository.dart, banking_repository.dart (Interface)
│   └── usecases/                          login, register, logout, getAccounts, getTransactions, transfer
├── data/                                  ชั้นข้อมูล (รู้แค่ domain)
│   ├── models/                            user_model.dart, account_model.dart, transaction_model.dart
│   ├── datasources/                       auth_local, auth_remote, banking_remote
│   └── repositories/                      auth_repository_impl.dart, banking_repository_impl.dart (มี mock data)
├── application/                           ชั้นจัดการสถานะ (Provider Notifiers)
│   ├── auth_notifier.dart
│   └── banking_notifier.dart
└── presentation/                          ชั้น UI
    ├── theme/app_theme.dart
    ├── widgets/                           bottom_nav.dart, helpers.dart
    └── screens/                           login, register, home, transactions, transfer, profile
```

---

## ตัวอย่างโค้ดแต่ละชั้นและหน้าที่

### Domain (entities / repositories / usecases)

ไฟล์ | Class | ทำอะไร
-----|-------|--------
`domain/entities/user.dart` | `User` | เก็บข้อมูลผู้ใช้ id, name, email, phone
`domain/entities/account.dart` | `Account` | เก็บข้อมูลบัญชี เลขที่บัญชี ประเภท ยอดเงิน สถานะล็อก มี `typeLabel` คืนข้อความภาษาไทย
`domain/entities/transaction.dart` | `Transaction` | เก็บธุรกรรม ประเภท จำนวนเงิน วันที่ มี `isIncome`, `typeLabel`
`domain/repositories/auth_repository.dart` | `AuthRepository` | Interface สำหรับ login/register/logout/ตรวจสอบ token
`domain/repositories/banking_repository.dart` | `BankingRepository` | Interface สำหรับดึงบัญชี/ธุรกรรม/โอนเงิน
`domain/usecases/*.dart` | `LoginUseCase`, `RegisterUseCase`, ฯลฯ | เหมือนตัวควบคุมธุรกิจ เรียก repository อีกที

### Data (models / datasources / repositories impl)

ไฟล์ | Class | ทำอะไร
-----|-------|--------
`data/models/*.dart` | `UserModel`, `AccountModel`, `TransactionModel` | แปลง JSON ↔ Dart object
`data/datasources/auth_local_datasource.dart` | `AuthLocalDataSource` | เก็บ/อ่าน/ลบ token ใน `flutter_secure_storage`
`data/datasources/auth_remote_datasource.dart` | `AuthRemoteDataSource` | เรียก REST API auth (รอ backend Go จริง)
`data/datasources/banking_remote_datasource.dart` | `BankingRemoteDataSource` | เรียก REST API banking (รอ backend Go จริง)
`data/repositories/auth_repository_impl.dart` | `AuthRepositoryImpl` | ทำตาม interface auth repository ปัจจุบันใช้ **mock** สำหรับทดสอบ
`data/repositories/banking_repository_impl.dart` | `BankingRepositoryImpl` | ทำตาม interface banking repository ปัจจุบันใช้ **mock** สำหรับทดสอบ

### Application (state management)

ไฟล์ | Class | ทำอะไร
-----|-------|--------
`application/auth_notifier.dart` | `AuthNotifier` | Provider จัดการสถานะการล็อกอิน ผู้ใช้ โหลด กำลังโหลด
`application/banking_notifier.dart` | `BankingNotifier` | Provider จัดการรายชื่อบัญชี รายการธุรกรรม โอนเงิน

### Presentation (UI)

ไฟล์ | Widget / Screen | ทำอะไร / กดแล้วเกิดอะไรขึ้น
-----|-----------------|------------------------------
`presentation/screens/login_screen.dart` | `LoginScreen` | หน้าเข้าสู่ระบบ กรอกอีเมล/รหัสผ่าน → กด "เข้าสู่ระบบ" → ถ้าสำเร็จไปหน้าแรก `/home` ถ้าไม่สำเร็จแสดง toast แจ้งผิดพลาด
`presentation/screens/register_screen.dart` | `RegisterScreen` | หน้าสมัครสมาชิก กรอกชื่อ/อีเมล/เบอร์/รหัสผ่าน → กด "สมัครสมาชิก" → สำเร็จไปหน้าแรก
`presentation/screens/home_screen.dart` | `HomeScreen` | หน้าแรก แสดงรายชื่อบัญชีทั้งหมด พร้อมยอดเงินและสถานะ → กดที่บัญชีใดจะเข้าไปดูธุรกรรมของบัญชีนั้น มีปุ่ม logout มุมขวาบน
`presentation/screens/transactions_screen.dart` | `TransactionsScreen` | แสดงรายการธุรกรรมของบัญชีที่เลือก มีไอคอนลูกศรขึ้น/ลง แสดงจำนวนเงินและวันที่
`presentation/screens/transfer_screen.dart` | `TransferScreen` | หน้าโอนเงิน เลือกบัญชีต้นทาง กรอกเลขบัญชีปลายทาง จำนวนเงิน หมายเหตุ → กด "ยืนยันโอนเงิน" → ถ้าสำเร็จกลับหน้าก่อนหน้า
`presentation/screens/profile_screen.dart` | `ProfileScreen` | แสดงโปรไฟล์ผู้ใช้ ชื่อ อีเมล เบอร์โทร → มีปุ่ม "ออกจากระบบ" สีแดง
`presentation/widgets/bottom_nav.dart` | `BottomNav` | แถบนำทางล่าง 4 เมนู: หน้าแรก / ธุรกรรม / โอนเงิน / โปรไฟล์
`presentation/widgets/helpers.dart` | ฟังก์ชันช่วย | `thbFormat` ฟอร์แมตเงินบาท, `maskAccount` ซ่อนเลขบัญชีเหลือ 4 ตัวท้าย, `buildTransactionItem` สร้าง ListTile แสดงธุรกรรม

---

## บัญชีทดสอบ (Mock)

เนื่องจาก backend Golang ยังไม่พร้อม จึงมี mock data เตรียมไว้ใน repository สำหรับทดสอบฟรอนท์เอนด์ได้ทันที

| รายการ | ค่า |
|--------|-----|
| อีเมล | `test@bank.com` |
| รหัสผ่าน | `123456` |

หลังล็อกอินสำเร็จจะมี mock user ชื่อ **"ทดสอบ ลูกค้า"** และ mock accounts 2 บัญชี:

1. บัญชีออมทรัพย์ `1234567890` — ยอดเงิน `฿55,000.00` — สถานะ: ปกติ
2. บัญชีกระแสรายวัน `0987654321` — ยอดเงิน `฿120,000.50` — สถานะ: ปกติ

mock ธุรกรรม 4 รายการ (สำหรับบัญชีแรก):

| # | ประเภท | จำนวน | หมายเหตุ | วันที่ |
|---|--------|--------|----------|--------|
| 1 | ฝากเงิน | +฿10,000.00 | เงินเดือนประจำเดือน | 15 ธ.ค. 2566 |
| 2 | โอนเงิน | -฿5,000.00 | โอนให้พ่อแม่ | 14 ธ.ค. 2566 |
| 3 | ถอนเงิน | -฿2,000.00 | ATM สาขาสีลม | 13 ธ.ค. 2566 |
| 4 | ฝากเงิน | +฿3,000.00 | เติมเงินจากบัตรเครดิต | 12 ธ.ค. 2566 |

---

## วิธีติดตั้งและรัน

### ขั้นตอนที่ 1 ติดตั้ง Flutter
ถ้ายังไม่มี Flutter ให้ติดตั้งจาก [flutter.dev](https://docs.flutter.dev/get-started/install) แล้วรันคำสั่งตรวจสอบ:

```bash
flutter doctor
```

### ขั้นตอนที่ 2 โหลด dependencies
```bash
cd F:\m_app
flutter pub get
```

### ขั้นตอนที่ 3 รันแอป
ต่อเครื่อง Android / iOS จริง หรือเปิด Android Emulator / iOS Simulator แล้วรัน:

```bash
flutter run
```

หรือรันบนเว็บเบราว์เซอร์:

```bash
flutter run -d chrome
```

### ตรวจสอบโค้ดว่าถูกต้องหรือไม่
```bash
flutter analyze lib/
```

---

## หน้าจอในแอปและการทำงาน

```
[Login Screen] ──กดสมัครสมาชิก──> [Register Screen]
      │
      └──กดเข้าสู่ระบบ (สำเร็จ)──> [Home Screen]
                                         │
                                         ├─กดบัญชีใดบัญชีหนึ่ง──> [Transactions Screen]
                                         │
                                         ├─เมนูล่าง: โอนเงิน────> [Transfer Screen]
                                         │
                                         ├─เมนูล่าง: โปรไฟล์───> [Profile Screen]
                                         │                         └─กดออกจากระบบ──> [Login Screen]
                                         │
                                         └─เมนูล่าง: ออกจากระบบ──> [Login Screen]
```

### ฟีเจอร์หลักที่มีในตอนนี้
- ✅ เข้าสู่ระบบ / สมัครสมาชิก (mock)
- ✅ ดูรายชื่อบัญชีและยอดเงิน
- ✅ ดูรายการธุรกรรมย้อนหลัง
- ✅ โอนเงินระหว่างบัญชี (mock สำเร็จเสมอถ้ากรอกจำนวนถูกต้อง)
- ✅ ดูโปรไฟล์ผู้ใช้
- ✅ ออกจากระบบ
- ✅ แจ้งเตือนด้วย toast เมื่อสำเร็จ / ผิดพลาด
- ✅ ซ่อนเลขบัญชีบางส่วน (เช่น `****7890`)
- ✅ แสดงสกุลเงินบาทและวันที่ภาษาไทย

---

## การเชื่อมต่อ Backend (Golang)

ปัจจุบันใช้ mock data ใน `data/repositories/` เพื่อให้ทดสอบ UI ได้ทันทีโดยไม่ต้องรอ backend

เมื่อ backend Go พร้อม ให้แก้ไฟล์ต่อไปนี้ให้เรียก API จริงแทน mock:

1. `lib/data/repositories/auth_repository_impl.dart` — เปลี่ยน `login()` / `register()` / `logout()` ให้เรียก `authRemote.login()` / `authRemote.register()` ฯลฯ
2. `lib/data/repositories/banking_repository_impl.dart` — เปลี่ยน `getAccounts()` / `getTransactions()` / `transfer()` ให้เรียก `bankingRemote` จริง

### Endpoint ที่เตรียมโค้ดไว้แล้ว (สมมุติ)

| ฟีเจอร์ | Method | Endpoint |
|--------|--------|----------|
| เข้าสู่ระบบ | `POST` | `/api/v1/auth/login` |
| สมัครสมาชิก | `POST` | `/api/v1/auth/register` |
| ออกจากระบบ | `POST` | `/api/v1/auth/logout` |
| ข้อมูลโปรไฟล์ | `GET` | `/api/v1/users/me` |
| รายชื่อบัญชี | `GET` | `/api/v1/accounts` |
| รายการธุรกรรม | `GET` | `/api/v1/accounts/{id}/transactions` |
| โอนเงิน | `POST` | `/api/v1/transfers` |

ฐาน URL ปัจจุบันตั้งไว้ที่ `http://10.0.2.2:8080` (สำหรับ Android emulator ชี้มาที่ localhost ของเครื่อง host) ถ้ารันบน iOS simulator ให้เปลี่ยนเป็น `http://localhost:8080` ถ้ารันบนเครื่องจริง ให้เปลี่ยนเป็น IP ของเครื่องที่รัน Go backend

---

## ธีมสีและดีไซน์

ออกแบบให้เรียบง่าย (Minimal) สไตล์แอปธนาคาร:

| สี | Hex | ใช้ตรงไหน |
|----|-----|-----------|
| Primary (Navy) | `#1F3A5F` | AppBar, ปุ่มหลัก, ไอคอนหลัก |
| Accent (เขียว) | `#2E8B57` | เงินเข้า, สถานะปกติ, ปุ่มสำเร็จ |
| Danger (แดง) | `#D32F2F` | เงินออก, สถานะถูกล็อก, ปุ่มออกจากระบบ |
| Surface | `#F5F7FA` | พื้นหลังหน้าจอ |
| Text Primary | `#1F2937` | ข้อความหลัก |
| Text Secondary | `#6B7280` | ข้อความรอง |

---

## หมายเหตุ

- โปรเจกต์นี้ยังไม่ได้เชื่อมต่อ API จริง ทั้งหมดเป็น mock data สำหรับทดสอบหน้าจอและการนำทางระหว่างหน้า
- หากต้องการ commit ลง git สามารถรันได้ที่โฟลเดอร์ `F:\m_app` โดย branch ปัจจุบันคือ `main`
- ถ้าต้องการเพิ่มฟีเจอร์ เช่น ล็อกอินด้วยลายนิ้วมือ (biometric), QR Payment, ชำระบิล, แจ้งเตือน push ให้แจ้งได้ครับ

---

สร้างขึ้นเมื่อ: 2026-12-18  
โฟลเดอร์โปรเจกต์: `F:\m_app`