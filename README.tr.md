# Xiaomi 12 (cupid) için HyperOS Leica Kamera

Leica stilleriyle HyperOS Kamera 6.2; cupid'deki AOSP tabanlı ROM'lar için root modülü.

**Bu bir beta sürümdür.** Kamera uygulaması tek bir Xiaomi 12'de, Evolution X (Android 17) ROM'unun
içinde denendi. Modülün kendisi henüz hiçbir telefona kurulmadı. Önce yedek al, çalışanı ve
çalışmayanı bildir.

[English](README.md)

## Deneme telefonunda çalıştığı görülenler

- Doğru renklerle fotoğraf ve video
- Gece modu
- Ön ve arka portre; kaydedilen fotoğrafta arka plan bulanık (yeni animasyonlardan önceki sürümde denendi)
- Leica filigranı
- Yeni animasyonlar: kamera diyaframla açılıyor, fotoğraf ve videolar galeri simgesine süzülüyor

## Gerekenler

- Xiaomi 12 (cupid). Başka cihazda kurulum durur.
- Android 16 ya da 17 tabanlı bir AOSP ROM'u. Yalnız Android 17 denendi.
- KernelSU ya da KernelSU tabanlı bir root yöneticisi. Magisk ve APatch denenmedi.

## Kurulum

1. ROM'unda Xiaomi kamerası varsa ve onu kendin güncellediysen: Ayarlar > Uygulamalar > Kamera >
   menü > Güncellemeleri kaldır.
2. Başka bir Xiaomi ya da Leica kamera modülü varsa kaldır ve yeniden başlat.
3. Zip dosyasını [Releases](../../releases) sayfasından indir, root yöneticisinden kur ve yeniden başlat.

Geri dönmek için modülü kaldır ve yeniden başlat. Telefon açılmazsa güvenli modda aç ya da root
yöneticinin kurtarma seçeneğiyle modülleri kapat.

## Bilinen sorunlar

- Kameranın ilk açılışında diyafram çıkmayabilir ve önizleme kısa süre beyaz görünebilir.
- Çekim sırasındaki diyafram yalnız Fotoğraf modunda çıkar.
- Fotoğraflarda kırmızı ile mavi yer değiştiriyorsa büyük olasılıkla ROM'unda kamera renk düzeltmesi
  eksiktir. Lütfen bildir.

## Sorun bildirme

Sorun çıkar çıkmaz root yöneticisinde modülün **Action** düğmesine bas. `Download/leica-cupid-log.txt`
dosyası oluşur. Dosyaya göz at, sonra ROM adını, Android sürümünü ve ne yaptığını yazarak yeni bir
[issue](../../issues) içinde paylaş.

HyperOS Kamera ve kütüphaneleri Xiaomi'ye aittir. Xiaomi ile bağlantısı yoktur. Kullanım sorumluluğu sana aittir.
