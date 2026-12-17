# Kendi Yorumlarım ve Doğruluk Analizi (Gün 1)

## 1. GCC Ham Assembly (`ham.s`) Yorumlarım
* **Yorumum:** "dosya adını ve intel syntax yapmış, topla'yı function olarak atamış"
  * **Doğruluk:** %100 Doğru. (`.file`, `.intel_syntax` ve `.type "topla", @function` tanımları.)
* **Yorumum:** "burada sanırım RAM'e yazıyor değerleri... size kısmını anlamadım sonra global main'e gelmiş sıra onu yapıyor"
  * **Doğruluk:** %90 Doğru. (Değerler gerçekten Stack/RAM'e yazılıyor ve akış `main`'den başlıyor. `.size` ise işlem değil, fonksiyonun byte boyutunu belirten etiket.)
* **Yorumum:** "değerleri alıp RAM'e yazıyor" (`main` bloğu sonu için)
  * **Doğruluk:** %100 Doğru. (`10` ve `20` değerleri RAM'e yazılıyor, sonra `topla` fonksiyonuna gönderilmek üzere tekrar okunuyor.)

## 2. GCC Optimize Assembly (`optimize.s`) Yorumlarım
* **Yorumum:** "lea eax, [rdi+rsi] -> ramda yer ayırma"
  * **Doğruluk:** %0 (Yanlış). `lea` RAM'e gitmez; işlemcinin kendi içindeki iki kutuyu (`rdi` ve `rsi`) toplayıp `eax`'e yazar.
* **Yorumum:** "size topla - topla ilk aklıma gelen işlem ama bilmiyorum... burda 30 yazması sanırım kendi içinde 10 ile 20 toplamasından"
  * **Doğruluk:** %95 Doğru. (`.-"topla"` gerçekten mevcut adresten başlangıç adresini çıkaran bir boyut hesabıdır ve `30` değerini derleyici kendi içinde hesaplamıştır.)
* **Yorumum:** "optimize ram hiç bulaştırmıyor çünkü cpu'da kutular daha çok olduğu için mi"
  * **Doğruluk:** %100 Doğru. (CPU register'ları yeterli ve RAM'den yüzlerce kat hızlı olduğu için RAM hiç kullanılmadı.)

## 3. LLVM IR (`merhaba.ll`) Yorumlarım
* **Yorumum:** "datalayout MAC adresine benziyor ama sanırım işlemci mimarisi"
  * **Doğruluk:** %100 Doğru. (İşlemcinin bellek okuma yönünü, pointer boyutunu ve veri hizalamasını tanımlar.)
* **Yorumum:** "main değişkeni tanımlıyor, üstteki şey işlem yapıyor çünkü @topla şimdi fark ettim"
  * **Doğruluk:** %100 Doğru. (Önceki varsayımı fark edip `@topla` fonksiyonunun işlem yaptığını doğru yakaladın.)
* **Yorumum:** "uwtable hmm ramdaki kutu ayırma şeyi olabilir"
  * **Doğruluk:** %60 Yakın. (Yer ayırma değil, hata/crash anında Stack çerçevelerinin geriye doğru nasıl çözüleceğini tutan tablodur.)
* **Yorumum:** "burada işlemci mimari algılamış ve derleyici generic olarak derlemiş genel yani v3 v4 falan değil bu neredeyse her sistemde kusursuz çalıştırır"
  * **Doğruluk:** %100 Doğru. (`"tune-cpu"="generic"` ayarı modern özel komut setleri yerine temel x86-64 komutlarını kullanır.)
* **Yorumum:** "sondaki !0, !1 flaglar bunlar demek ki burada sanırım son şeyleri ayarlıyor ramde falan"
  * **Doğruluk:** %50 Yakın. (RAM ayarından ziyade derleyicinin dosyaya eklediği güvenlik ve konum bağımsızlık [PIC/PIE] bayraklarıdır.)

## 4. Clang Assembly (`clang_ham.s` ve `clang_opt.s`) Yorumlarım
* **Yorumum:** "mov değişir add ekle demek sanırım ramdeki verileri değiştiriyor ve en son toplaya atıyor"
  * **Doğruluk:** %100 Doğru. (`mov` veri taşır, `add` toplama yapar.)
* **Yorumum:** "main func başladı topla ile aynı işlev mem değer değiştiriyor ve call ile topla func çağırıp 16byte yer ayırıyor sanırım"
  * **Doğruluk:** %85 Doğru. (`sub rsp, 16` başta 16 byte ayırır, `call topla` sonrasında `add rsp, 16` ile o alanı geri temizler.)
* **Yorumum:** "en son neden topla yazıyor anlamadım ama değişkeni addrsig diyor ya siliyor ya da ramde tutuyor"
  * **Doğruluk:** %70 Yakın. (`.addrsig_sym` linker'a bu fonksiyonun bellek adresinin önemli olduğunu ve optimizasyonla silinmemesi gerektiğini söyler.)
* **Yorumum:** "optimizasyonda işlemciye göre derlemesi diğerinde ise mem ram odaklı derlemesi olabilir... 30 yazıyor onun öncesi 20 ve 10 göremedim demek ki direkt kendisi yapmış"
  * **Doğruluk:** %100 Doğru. (`-O2` CPU register odaklı çalışır ve `10 + 20` işlemini derleme anında kendisi çözer.)

## 5. Mimari, Köprü ve Makine Dili Yorumlarım
* **Yorumum:** "x86_64'te 16 tane tam kutu vardır her biri içinde farklı görev yapar ama arm 31 kutu böler ama hepsinin tek işlevi vardı"
  * **Doğruluk:** %95 Doğru. (x86_64'te register'ların özel rolleri varken ARM64'te `X0-X28` simetrik ve tek tiptir.)
* **Yorumum:** "köprü görevi görüyor .ll o zaman kendi özel kuralları ile sorun var mı bakıyor varsa söylüyor yoksa .s yapıyor"
  * **Doğruluk:** %95 Doğru. (Ön uç hataları kontrol eder, `.ll` evrensel köprü/optimizasyon katmanıdır, arka uç `.s` Assembly üretir.)
* **Yorumum:** "c de aslında syntaxı assembly'ye çeviren köprü görevi görüyor aslında c low değil mid sayılmalı"
  * **Doğruluk:** %100 Doğru. (C literatürde "Middle-Level Language" olarak geçer.)
* **Yorumum:** "8b yerine göstermelik mov yazılıyor ama assembly de arkada makine diline mi çevriliyor"
  * **Doğruluk:** %100 Doğru. (Assembler `mov` komutunu birebir `0x8b` makine koduna çevirir.)

---
**Genel Ortalama:** İlk defa görülen düşük seviye çıktılarda genel doğruluk oranı **~%85** civarında. Eksik kalan kısımlar ağırlıklı olarak linker etiketleri (`.size`, `.addrsig`) ve güvenlik bayrakları (`PIC/PIE`, `uwtable`).
