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
