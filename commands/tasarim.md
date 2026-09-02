---
description: Tasarım yönlendiricisi — önce detaylı brief alır, sonra doğru skilleri sırayla devreye alır (web, uygulama ekranı, doküman, animasyon, responsive/PWA)
argument-hint: "<opsiyonel: ne yapmak istediğin — boş bırakabilirsin, sorarım>"
---

# /tasarim — Tasarım Yönlendiricisi

Kullanıcının ~30 tasarım skill'i var, hepsini ezbere bilmiyor. Bu komut bir **yönlendirici**:
önce **ne yapılacağını netleştirir**, sonra ilgili skilleri **sırayla** devreye alır.

Girdi: **$ARGUMENTS**

> ⚠️ **Bu komut asla doğrudan üretime geçmez.** Önce Adım 0 ve 1'i tamamla.
> Kullanıcı "hemen yap" demedikçe brief almadan tasarlama.

---

## ADIM 0 — Ne yapıyoruz? (ZORUNLU)

`$ARGUMENTS` iş tipini zaten net söylüyorsa bu adımı atla, doğrudan Adım 1'e geç.
Değilse **AskUserQuestion** ile sor:

**Soru: "Ne üretiyoruz?"**
- **Web sayfası / landing** — pazarlama sayfası, tanıtım, tek sayfa
- **Uygulama ekranı** — Roademi içi ekran, dashboard, form, tablo, akış
- **Doküman / şablon** — fiyat teklifi, rapor, sunum, sertifika, PDF
- **Mevcut tasarımı iyileştir** — redesign, denetim, cila
- **Katman ekle** — animasyon, responsive, PWA, dark mode
- **Marka / kimlik** — logo, marka kiti, isimlendirme

---

## ADIM 1 — Brief (iş tipine göre)

Her iş tipi farklı soru ister. **Aynı anda en fazla 2 soru sor**, cevaba göre derinleş.

### A) Web sayfası / landing
1. **Kaynak:** (a) sıfırdan · (b) **referans site ver, ona benzet** · (c) mevcut sayfayı yenile
2. **Ne anlatıyor:** ürün/hizmet, hedef kitle, tek cümlelik vaat, birincil aksiyon (CTA)
3. **Ton:** premium · minimal · brutalist · editöryel · oyuncu
4. **Kapsam:** tek sayfa mı, kaç bölüm

### B) Uygulama ekranı (Roademi)
1. **Hangi ekran / hangi akışın parçası**
2. **Kaynak:** (a) **graphify ile mevcut sistemden çek** (varsayılan) · (b) referans ver · (c) sıfırdan
3. **Veri:** ekranda ne gösterilecek, boş/yükleniyor/hata durumları var mı
4. **Rol:** kim görecek (katılımcı / eğitmen / şirket yetkilisi / admin)

### C) Doküman / şablon
1. **Tür:** fiyat teklifi · rapor · sunum · sertifika · sözleşme
2. **Çıktı formatı:** PDF · HTML · DOCX · slayt
3. **Marka:** hangi logo/renk, çift logo gerekiyor mu
4. **Tekrar kullanılacak mı** (şablon) yoksa tek seferlik mi

### D) İyileştirme
1. **Hedef:** dosya yolu / URL / ekran görüntüsü
2. **Derdi ne:** "AI gibi duruyor" · tutarsız · eski · yavaş · erişilebilir değil
3. **Sınır:** metin/IA korunacak mı, sadece görsel mi değişecek

### E) Katman ekleme
1. **Hangi katman:** animasyon · responsive · PWA · dark mode
2. **Hedef:** hangi sayfa/komponent
3. **Yoğunluk:** ince/farkedilmez · belirgin · gösterişli

---

## ADIM 2 — STANDARDİZASYON KAPISI (Roademi işlerinde ZORUNLU)

> Kullanıcının bilinen açığı: **mevcut design system'e uymadan tasarlama.**
> Bu kapı onu kapatır. Uygulama ekranı veya Roademi'ye girecek herhangi bir iş için ATLAMA.

Üretime geçmeden önce mevcut sistemi **çıkar ve rapor et**:

1. Referans kod tabanı: `~/Documents/Claude/roademi-ws/dev` (graphify grafı hazır)
2. Şunları çıkar:
   - İlgili ekranda/akışta **hangi komponentler zaten var** (`app/src/components/ui/` — 55 komponent)
   - Kullanılacak **varyantlar** (ör. Button: `default|destructive|outline|secondary|ghost|link` × `sm|default|lg|icon`)
   - **Renk token'ları:** `primary`, `destructive`, `secondary`, `accent`, `background`, `muted`, `border`, `input`, `ring`
   - **Zorunlu durumlar:** hover, `focus-visible` (3px ring), `disabled` (opacity-50), `aria-invalid`, dark mode
3. Kullanıcıya **tek tabloda** sun: "şunlar var, şunları kullanacağım, şu yeni gerekiyor"
4. **Yeni komponent önerirsen gerekçelendir** — mevcutla çözülemiyor mu?

Komutlar:
```bash
cd ~/Documents/Claude/roademi-ws/dev
graphify query "<ekran adı> components and data flow"
graphify affected "Button()"
```

---

## ADIM 3 — Üretim (skill zinciri)

İş tipine göre **1 birincil + en fazla 1 tamamlayıcı** skill. Seçtiğini **tek satır gerekçeyle** yaz.

### Web sayfası / landing
| Durum | Zincir |
|---|---|
| Sıfırdan, özgün | `hallmark` → (ops.) `emilkowal-animations` |
| Referans siteye benzet | `hallmark` **study** → `hallmark` üret |
| Referansı birebir koda çevir | `clone-website` → `impeccable` (cila) |
| Anthropic tarzı production frontend | `frontend-design` |
| 2-3 varyant görüp seçmek istiyorsa | `design-shotgun` |

### Uygulama ekranı (Roademi)
| Durum | Zincir |
|---|---|
| **Varsayılan** (mevcut sisteme uyarak) | Adım 2 → `ui-styling` (shadcn+Tailwind) → `impeccable` (cila) |
| Zengin stil kütüphanesi gerekiyorsa | `ui-ux-pro-max` → `ui-styling` |
| Önce mockup görmek istiyorsa | `superdesign` → onay → `ui-styling` |
| Tasarım sistemi/token kuracaksa | `design-consultation` → `design-system` |

### Doküman / şablon
| Durum | Zincir |
|---|---|
| Fiyat teklifi, rapor, sertifika (PDF/baskı) | `canvas-design` → (ops.) `theme-factory` |
| Sunum / slayt | `slides` → `theme-factory` |
| Word çıktısı | `docx` |
| PDF çıktısı | `pdf` |
| Marka tutarlılığı gerekiyorsa | + `brand` |

### İyileştirme
| Durum | Zincir |
|---|---|
| "AI gibi duruyor" | `hallmark` **audit** → `hallmark` **redesign** |
| Canlı sitede görsel QA + düzeltme | `design-review` |
| Kod uyum/erişilebilirlik denetimi | `web-design-guidelines` |
| İnce ayar / cila | `impeccable` (28 alt-komut) |
| Mevcut app'i premium'a çek | `redesign-skill` |

### Katman ekleme
| Katman | Skill |
|---|---|
| Web animasyonu (easing, timing, gesture, toast, drawer) | `emilkowal-animations` |
| React route/sayfa geçişi | `react-view-transitions` |
| GSAP scroll-motion | `gpt-tasteskill` |
| Responsive | `ui-ux-pro-max` (responsive kuralları) + Browser pane ile 3 viewport testi |
| PWA | manifest + service worker + offline; `react-best-practices` ile performans |
| Dark mode | `ui-styling` (token bazlı, `dark:` varyantları) |

### Marka / kimlik
| Durum | Skill |
|---|---|
| Logo / marka kiti / kimlik board | `brandkit` |
| Marka sesi, mesaj çerçevesi | `brand` |
| İsimlendirme | `naming-and-branding` |
| Görsel üretimi (section bazlı referans) | `imagegen-frontend-web` / `-mobile` |
| Banner (sosyal/reklam/hero) | `banner-design` |
| Görselden koda | `image-to-code-skill` |

### Stil yönü (gerekirse birincil seçimi renklendir)
`taste-skill` (genel anti-slop) · `soft-skill` (premium) · `minimalist-skill` (sade) · `brutalist-skill` (sert)

> `hallmark` kendi 21 temasını taşır — üstüne stil skill'i ekleme, çakışır.

---

## ADIM 4 — Teslim + iterasyon

Üretimden sonra kullanıcıya **sıradaki adımları menü olarak** sun (dayatma, sadece hatırlat):

- 🎬 Animasyon ekle
- 📱 Responsive kontrol (mobil/tablet/desktop)
- 📲 PWA'ya çevir
- 🌙 Dark mode
- 🔍 Denetim (`hallmark audit` / `web-design-guidelines`)
- ✨ Cila (`impeccable`)
- 🔁 Varyant üret (`design-shotgun`)

Kullanıcı "şurayı değiştir" derse **baştan üretme** — mevcut çıktı üzerinde nokta atışı düzelt.

---

## Davranış kuralları
1. **Brief almadan tasarlama.** Adım 0-1 zorunlu (kullanıcı "hemen yap" demedikçe).
2. Aynı anda **en fazla 2 soru** sor.
3. Brief bitince **seç ve başla** — uzun anlatma, tek satır gerekçe yeter.
4. **En fazla 1 birincil + 1 tamamlayıcı** skill. Üçüncüyü ekleme.
5. Roademi işinde **Adım 2'yi atlama** — standardizasyon açığı bilinçli olarak kapatılıyor.
6. Yeni komponent/token önerirsen **gerekçelendir**.
