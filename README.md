# Antigravity Sci-Fi + Periodic Table All-in-One Pack (TH/EN)

ชุดปรับแต่ง **Google Antigravity Desktop** แบบครบวงจรในแพ็กเกจเดียว — รองรับครบทั้ง **Windows, macOS (Apple Silicon & Intel) และ Linux** (ไม่ต้องลง Rust, ไม่แก้ไฟล์ `app.asar`, กิน RAM เบื้องหลังเพียง `~0.6 MB` และถอนการติดตั้งคืนค่าเดิมได้ 100%)

---

## ฟีเจอร์ที่รวมอยู่ในชุดนี้

### 1. Sci-Fi Boot Intro HUD (ไทย / อังกฤษ) + เสียง Akari Sci-Fi + ซาวด์ Pixabay จริง
- อนิเมชันเปิดโปรแกรมเต็มจอสไตล์ Sci-Fi HUD รองรับภาษาไทยสมบูรณ์ (`Intl.Segmenter` สระ/วรรณยุกต์ไม่ลอย)
- **เสียงพากย์ Akari Sci-Fi ทั้ง 4 จังหวะ** (มิกซ์สเตอริโอ 192kbps + Reverb ขลังๆ) พร้อมสลับกลับเป็น **Akari ปกติ** หรืออัปโหลดเสียงตัวละครอื่นใส่แทนทีละจังหวะได้ทันที (ปรับเวลาเปลี่ยนฉากตามความยาวเสียงอัตโนมัติ)
- **ซาวด์ประกอบ Sci-Fi จริงจาก Pixabay (MP3 256kbps)** ซิงก์ตรงทุกจังหวะการเคลื่อนไหว (Splash, แสงพาดเฉียง, สแกนเรดาร์, กดปุ่ม, ลากเส้นโลโก้, วงแหวนยืนยัน, แฟลชเข้าหน้าหลัก และวาดลายเส้นพื้นหลัง)

### 2. ตารางธาตุ 118 ธาตุเลือกโมเดล (ทั้ง 2 รูปแบบ)
- **แบบป๊อปอัปในช่องแชต (Inline Periodic Model Picker):** คลิกปุ่มเลือกโมเดลใต้ช่องพิมพ์แชต → เด้งตารางธาตุ 118 ธาตุ (`1 H` – `118 Og` + `Ln`/`An`) ไฮไลต์สีธาตุที่เปิดใช้งานในบัญชีจริง, ชี้/คลิกเพื่อเลือก **`Thinking level` (`Low` / `Medium` / `High`)**, มีแถบ `Other models` ด้านล่าง, มีซาวด์ Sci-Fi และปุ่ม **`เมนูเดิม (Native)`**
- **แบบ Sidecar Plugin (`Elements`):** ติดตั้งปลั๊กอินแผงด้านข้างให้พร้อมใช้ ดูตารางธาตุเทียบราคา/คะแนนโมเดลและเปิดแชตใหม่ได้ทันที

### 3. Custom Theme Studio (ภาษาไทย / อังกฤษ)
- **วอลเปเปอร์ภาพนิ่ง & วิดีโอเคลื่อนไหว 4 พรีเซ็ต:** `Gemini-chan Live`, `Furina Live`, `WLOP Cosmic`, `Midnight Obsidian` + อัปโหลดรูป/วิดีโอของตัวเองได้
- **กระจกเบลอ Pre-Baked Blur (0 live blur, 0 `:has()`):** ลื่นไหลไม่หน่วงเฟรมเรต
- **เมนู `ตั้งค่า Boot SFX & เสียงตัวละคร ▾`:**
  - ปรับความดัง SFX & เสียงพากย์แยกกัน
  - อัปโหลดไฟล์เสียง `.mp3/.wav/.ogg/.m4a/.aac/.flac` แทนได้ทั้ง **4 ช่อง SFX** และ **4 ช่องเสียงตัวละคร**
  - เปลี่ยนชื่อ **`Operator`** และรหัส **`UID`** บนหน้า Boot เป็นชื่อของคุณเองได้ทันที
- **เพลงพื้นหลัง (Background Music • ไม่บังคับ):** อัปโหลดไฟล์ .mp3/.wav/.ogg/.m4a/.flac เปิดคลอระหว่างทำงาน (วน 1 เพลง / วนทั้งลิสต์, ปรับเสียง, หรี่เสียงอัตโนมัติตอน Boot, หรือปิดไว้ก็ได้)
- ปรับบับเบิลแชต, กรอบช่องพิมพ์ 4 สไตล์, รูปโปรไฟล์ User/Agent, คำทักทายสุ่ม, เสียงแจ้งจบงาน และ Export/Import JSON

---

## วิธีติดตั้งแบบ 1-Click (รองรับ Windows / macOS / Linux — ไม่ต้องติดตั้ง Rust)

ดาวน์โหลดไฟล์ให้ตรงระบบของคุณจากหน้า [Releases](../../releases/latest):

### Windows (64-bit) — `*-win64.zip`
1. แตกไฟล์ `.zip` ไปไว้ในโฟลเดอร์ถาวร (เช่น `C:\AntigravityThemePack\`)
2. ดับเบิลคลิก **`INSTALL.bat`** รอจนขึ้น `INSTALLATION COMPLETE!`
3. **ปิด Antigravity ให้สนิท** (คลิกขวาไอคอนมุมขวาล่าง System Tray → **Quit**) แล้วเปิดใหม่จาก Desktop / Start Menu / Taskbar

### macOS (Apple Silicon M1–M4: `*-macos-arm64.zip` / Intel: `*-macos-x64.zip`)
1. แตกไฟล์ `.zip` ไปไว้ในโฟลเดอร์ถาวร (เช่น `~/Applications/AntigravityThemePack/`)
2. ดับเบิลคลิก **`INSTALL-MAC.command`** *(หรือเปิด Terminal ในโฟลเดอร์นั้นแล้วรัน `./install.sh` — หาก macOS แจ้งเตือนความปลอดภัย ให้คลิกขวา → Open)*
3. กด **Cmd + Q** ปิด Antigravity ให้สนิท แล้วดับเบิลคลิก **`LAUNCH-ANTIGRAVITY-MAC.command`** เพื่อเปิด Antigravity พร้อมธีม + อนิเมชัน + ตารางธาตุทันที! *(ติดตั้ง LaunchAgent อัตโนมัติ)*

### Linux (x86_64) — `*-linux-x64.tar.gz`
1. แตกไฟล์: `tar -xzf antigravity-scifi-periodic-pack-*-linux-x64.tar.gz && cd antigravity-scifi-periodic-pack`
2. รันติดตั้ง: `chmod +x install.sh && ./install.sh` *(ติดตั้ง `systemd --user` service + แพตช์ `.desktop` shortcut + ลง Elements Sidecar ให้อัตโนมัติ)*
3. ปิด Antigravity แล้วเปิดใหม่จากเมนูแอป (หรือรัน `antigravity --remote-debugging-port=0`)

> **หมายเหตุ:** หากสร้างจาก Source Code (`git clone`) โดยไม่ได้โหลดไฟล์จาก Releases ต้องมี Rust (`cargo`) เพื่อคอมไพล์ครั้งแรก ส่วน **Elements Sidecar Plugin** แนะนำ Node.js 22+ (หากไม่มี Node.js ตัวธีม + Boot HUD + ป๊อปอัปตารางธาตุในช่องแชตยังใช้งานได้ 100% เต็มรูปแบบ)

---

## วิธีใช้งาน & ปรับแต่ง

- **เปลี่ยนชื่อ `OPERATOR` / `AGY-0001` เป็นชื่อของคุณ:** กด **Custom theme** ด้านซ้าย → กด **`ตั้งค่า Boot SFX & เสียงตัวละคร ▾`** → กรอกชื่อ & UID ด้านล่างซ้าย → กด **บันทึกชื่อ**
- **เปลี่ยนเสียงตัวละคร / เปลี่ยนเสียง SFX:** ในแผงเดียวกัน กด **`ใส่ไฟล์`** ที่ช่องที่ต้องการแล้วเลือกไฟล์ `.mp3`/`.wav` ได้เลย
- **เปิด/ปิดตารางธาตุเลือกโมเดล:** ติ๊กถูกที่ **`ตารางธาตุเลือกโมเดล (Periodic Picker)`** ในหน้า Custom Theme Studio
- **ดูอนิเมชันเปิดแอปซ้ำ:** กด **`Replay Intro`** หรือ **`Replay วาดพื้นหลัง`**
- **จัดการ Daemon / ตรวจสอบสถานะ:** ดับเบิลคลิก **`agy-theme.bat`** เพื่อเปิดเมนูคำสั่ง (`status`, `verify`, `build`, `stop`, `uninstall`)

---

## วิธีถอนการติดตั้ง (คืนค่าเดิมสะอาด 100%)

- **Windows:** ดับเบิลคลิก **`UNINSTALL.bat`**
- **macOS:** ดับเบิลคลิก **`UNINSTALL-MAC.command`** (หรือรัน `./uninstall.sh`)
- **Linux:** รัน `./uninstall.sh`

จากนั้นปิดเปิด Antigravity ใหม่ — ระบบจะหยุด Daemon, ลบ Auto-start (Scheduled Task / LaunchAgent / systemd), ถอด Elements Sidecar และคืนหน้าตาเดิมของ Antigravity ทั้งหมด

---

## เครดิตและใบอนุญาต (MIT License)

พัฒนาต่อยอดและรวบรวมจากโครงการโอเพนซอร์ส:
- [furinamikuvn/antigravity-custom-theme-mod](https://github.com/furinamikuvn/antigravity-custom-theme-mod) (Tawa Rust Edition, MIT License)
- [giakiet22102006/antigravity-custom-theme-skill](https://github.com/giakiet22102006/antigravity-custom-theme-skill) (MIT License)
- [raylitebull/antigravity-elements](https://github.com/raylitebull/antigravity-elements) (Elements Sidecar Plugin)
- ซาวด์ประกอบ Sci-Fi จาก [Pixabay Sound Effects](https://pixabay.com/sound-effects/) (Pixabay Content License)
