## 8. CPU Kutularının (Register) Boyut Hiyerarşisi ve Ezber Şifreleri
* **Kendi Kuralım:** 8-bit (`AL` - Low), 16-bit (`AX` - Extended), 32-bit (`EAX`), 64-bit (`RAX` - Register). Fiziksel olarak tek bir 64-bitlik kutunun sağ ucundan koparılan dilimlerdir.
* *(Not: Arduino'daki `RX/TX` seri haberleşme pinleri ile işlemci içindeki `RAX/RDX` register'ları isim benzerliği dışında farklı kavramlardır.)*

| 64-bit (8 Byte) | 32-bit (4 Byte - `int`) | 16-bit (2 Byte - `short`) | 8-bit (1 Byte - `char`) | Ana Görevi & Akılda Tutma Şifresi |
| :--- | :--- | :--- | :--- | :--- |
| **`RAX`** | `EAX` | `AX` | `AL` | **A = Answer:** Fonksiyon dönüş (`return`) cevabı buraya konur. |
| **`RBX`** | `EBX` | `BX` | `BL` | **B = Base:** Genel amaçlı kalıcı veri kutusu. |
| **`RCX`** | `ECX` | `CX` | `CL` | **C = Counter:** Döngü sayacı (`for`, `while`) ve 4. parametre. |
| **`RDX`** | `EDX` | `DX` | `DL` | **D = Data:** Büyük çarpma/bölme ve 3. parametre. |
| **`RSI`** | `ESI` | `SI` | `SIL` | **Source Index:** Bellek kaynağı ve **2. fonksiyon parametresi**. |
| **`RDI`** | `EDI` | `DI` | `DIL` | **Destination Index:** Bellek hedefi ve **1. fonksiyon parametresi**. |
| **`RBP`** | `EBP` | `BP` | `BPL` | **Base Pointer:** Fonksiyonun Stack taban adresi. |
| **`RSP`** | `ESP` | `SP` | `SPL` | **Stack Pointer:** Stack belleğinin en tepesi. |
| **`RIP`** | `EIP` | `IP` | - | **Instruction Pointer:** O an çalışan sıradaki komutun adresi. |

* **Parametre Sırası Tekerlemesi (Linux System V ABI):** `RDI` -> `RSI` -> `RDX` -> `RCX` (1., 2., 3. ve 4. parametreler).

//

# 🛠️ Low-Level & Reverse Engineering El Kitabı (x86_64 & ARM64)

## 1. x86_64 CPU Kutuları (Registers) & Şifreleri
Tek bir 64-bit fiziksel kutunun sağ ucundan koparılan veri dilimleridir:
`[ RAX (64-bit) [ EAX (32-bit) [ AX (16-bit) [ AL (8-bit) ] ] ] ]`

| 64-bit (8B) | 32-bit (4B - `int`) | 16-bit (2B - `short`) | 8-bit (1B - `char`) | Görevi & Akılda Tutma Şifresi |
| :--- | :--- | :--- | :--- | :--- |
| **`RAX`** | `EAX` | `AX` | `AL` | **A = Answer:** Fonksiyon dönüş (`return`) değeri buraya konur. |
| **`RBX`** | `EBX` | `BX` | `BL` | **B = Base:** Genel amaçlı kalıcı veri kutusu. |
| **`RCX`** | `ECX` | `CX` | `CL` | **C = Counter:** Döngü sayacı (`for`, `while`) ve **4. parametre**. |
| **`RDX`** | `EDX` | `DX` | `DL` | **D = Data:** Çarpma/bölme ve **3. parametre**. |
| **`RSI`** | `ESI` | `SI` | `SIL` | **Source Index:** Bellek kaynağı ve **2. parametre**. |
| **`RDI`** | `EDI` | `DI` | `DIL` | **Destination Index:** Bellek hedefi ve **1. parametre**. |
| **`RBP`** | `EBP` | `BP` | `BPL` | **Base Pointer:** Mevcut fonksiyonun Stack (RAM) taban adresi. |
| **`RSP`** | `ESP` | `SP` | `SPL` | **Stack Pointer:** Stack belleğinin en tepesindeki güncel adres. |
| **`R8`-`R15`** | `R8D`-`R15D` | `R8W`-`R15W` | `R8B`-`R15B` | Ekstra kutular (`R8` = 5. parametre, `R9` = 6. parametre). |
| **`RIP`** | `EIP` | `IP` | - | **Instruction Pointer:** Sıradaki makine komutunun adresi *(Exploit hedefi)*. |

* **Linux Fonksiyon Parametre Sırası:** `RDI` → `RSI` → `RDX` → `RCX` → `R8` → `R9`

---

## 2. x86_64 Temel Assembly Komut Sözlüğü

### Veri Taşıma ve Bellek (RAM ↔ CPU)
* **`mov a, b`**: `b` değerini `a`'ya kopyalar (`a = b`). Köşeli parantez `` varsa RAM'e gider.
* **`lea a, [adres]`**: RAM'e girmez; sadece parantez içindeki **bellek adresini hesaplar** ve `a`'ya yazar (`&degisken`).
* **`push a` / `pop a`**: Stack'in en üstüne veri koyar / Stack'ten veri çeker.
* **`movzx` / `movsx`**: Küçük veriyi büyük kutuya taşırken boş bitleri `0` ile (`zx`) veya işaret bitiyle (`sx`) doldurur.

### Matematik ve Mantık
* **`add a, b` / `sub a, b`**: Toplama (`a += b`) ve çıkarma (`a -= b`).
* **`imul` / `idiv`**: İşaretli çarpma ve bölme.
* **`shl a, 1` / `shr a, 1`**: Bit kaydırma (`a * 2` ve `a / 2` için derleyici hilesi).
* **`xor eax, eax`**: Kutuyu sıfırlama (`eax = 0`).

### Koşullar ve Dallanma (`if` / `while`)
* **`cmp a, b`**: `a` ile `b`'yi kıyaslar (çıkarır) ve işlemci bayraklarını günceller.
* **`test a, a`**: Kutunun `0` olup olmadığını kontrol eder (`a & a`).
* **`jmp` / `je` / `jne`**: Koşulsuz atla / Eşitse atla (`==`) / Eşit değilse atla (`!=`).
* **`jg` / `jl`**: Büyükse atla (`>`) / Küçükse atla (`<`).

### Fonksiyon İskeleti (Ham `-O0` / RAM Odaklı Kod Kalıbı)
```assembly
push rbp            ; 1. Eski tabanı yedekle (Prologue)
mov  rbp, rsp       ; 2. Yeni Stack alanı kur
sub  rsp, 16        ; 3. RAM'de yerel değişkenler için yer aç
...                 ; [Fonksiyon Gövdesi]
leave               ; 4. RAM alanını kapat (Epilogue)
ret                 ; 5. Çağrıldığı adrese (RIP) geri dön
```

---

## 3. Veri Boyutu Etiketleri & Bellek Kuralları
* **`BYTE PTR`**: 1 Byte (`char`) | **`WORD PTR`**: 2 Byte (`short`) | **`DWORD PTR`**: 4 Byte (`int`) | **`QWORD PTR`**: 8 Byte (`long`, `pointer`)
* **Little Endian:** x86_64 ve ARM64 sayıları belleğe tersten yazar (`0x1e` → `1e 00 00 00`).
* **ELF Magic Bytes:** `7f 45 4c 46` (`.ELF`) | Mimari: `0x3E` = x86_64, `0xB7` = ARM64.
* **Stack Canary (`fs:40` + `__stack_chk_fail`):** Buffer Overflow'a karşı Stack sonuna konulan gizli doğrulama değeri.

---

## 4. Android / ARM64 (RISC) Hızlı Karşılaştırma Tablosu
* **Kutular:** `X0`–`X30` (64-bit), `W0`–`W30` (32-bit). `X0`–`X7` parametre ve dönüş değeridir; `X30` dönüş adresidir (`LR`).
* **Komut Karşılıkları:** `LDR` (RAM'den oku) | `STR` (RAM'e yaz) | `BL` (Fonksiyon çağır / `call`) | `RET` (Dön).

---

## 5. Terminal Analiz Komutları
* `gcc -O0 -S -masm=intel -fno-asynchronous-unwind-tables dosya.c -o ham.s` *(Gürültüsüz Intel Assembly)*
* `clang --target=aarch64-linux-android -O0 -S dosya.c -o arm64.s` *(Android ARM64 Assembly)*
* `objdump -d -M intel dosya` *(Derlenmiş binary'yi disassemble et)*
* `xxd dosya | head -n 20` *(Hex ve ASCII byte analizi)*
