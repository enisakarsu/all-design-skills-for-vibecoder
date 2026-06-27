---
description: Tasarım skill yönlendiricisi — göreve göre en uygun tasarım skill'ini otomatik seçip devreye alır
argument-hint: "<tasarım görevi, örn: 'login sayfasını yeniden tasarla' / 'premium landing yap' / 'animasyon ekle'>"
---

# /tasarim — Tasarım Skill Yönlendiricisi

Kullanıcı global'e ~100 tasarım skill'i kurdu ve hepsini ezbere bilmiyor. Bu komut bir **router**: görevi oku, aşağıdaki tablodan **en uygun skill(ler)i sen seç ve otomatik devreye al**. Kullanıcı tek tek skill adı bilmek zorunda değil.

Görev: **$ARGUMENTS**

## Nasıl davran
1. `$ARGUMENTS` boşsa kullanıcıya "ne tasarlayalım?" diye tek cümlede sor; doluysa direkt ilerle.
2. Görevi sınıflandır (yeni yapım / redesign / kritik-denetim / animasyon / marka / görsel-üretim / mockup-önce).
3. **"Tasarım"** başlığı altında: seçtiğin skill(ler)i ve **tek satır gerekçeyi** yaz (örn. "→ `soft-skill` seçildi: premium ajans hissi istendi").
4. Seçtiğin skill'i **Skill aracıyla çağır** ve işe başla. Gerekirse stil skill'i + denetim skill'ini **zincirle** (önce üret, sonra `impeccable`/`web-design-guidelines` ile denetle).
5. Emin değilsen kısa bir AskUserQuestion ile stil yönü sor (minimalist mi / premium mi / brutalist mi), sonra ilerle. Uzun anlatma — seç ve uygula.

## Yönlendirme tablosu

### Stil / yön (yeni frontend üretimi)
| Görev sinyali | Skill |
|---|---|
| Genel "güzel/şık frontend, AI işi gibi durmasın", yön belirsiz | `taste-skill` (varsayılan) |
| Pahalı/lüks/premium ajans hissi | `soft-skill` |
| Sade, temiz, editöryel | `minimalist-skill` |
| Brutalist / terminal / blueprint / sert | `brutalist-skill` |
| Yoğun GSAP scroll-motion + AIDA pazarlama yapısı | `gpt-tasteskill` |

### Redesign / iyileştirme
| Görev sinyali | Skill |
|---|---|
| Mevcut site/app'i premium'a çek (audit-first) | `redesign-skill` |
| UI kalite/erişilebilirlik denetimi, kuralları kontrol | `web-design-guidelines` |
| Kapsamlı tasarım dili + cila (critique/audit/polish/bolder/quieter/layout/typeset/distill...) | `impeccable` (28 alt-komut) |

### Animasyon / etkileşim
| Görev sinyali | Skill |
|---|---|
| Web animasyon kuralları (easing/timing/gesture/toast/drawer) | `emilkowal-animations` |
| React View Transition API ile sayfa/route geçişleri | `react-view-transitions` |

### Marka / kimlik
| Görev sinyali | Skill |
|---|---|
| Marka kiti, logo sistemi, kimlik board'ları | `brandkit` |

### Görsel üretimi (kod değil, referans görsel)
| Görev sinyali | Skill |
|---|---|
| Web için section-bazlı tasarım referans görselleri | `imagegen-frontend-web` |
| Mobil ekran konsept görselleri | `imagegen-frontend-mobile` |
| Görselden koda dönüştürme | `image-to-code-skill` |
| Google Stitch için DESIGN.md | `stitch-skill` |

### Workflow / mod
| Görev sinyali | Skill |
|---|---|
| "Önce mockup görmek istiyorum, onaylayınca kodla" (SuperDesign CLI ile) | `superdesign` |
| Uzun/eksiksiz kod üretimini zorla (truncation engelle) | `output-skill` |

### Kod kalitesi (tasarımı koda dökerken birlikte kullan)
| Görev sinyali | Skill |
|---|---|
| React/Next.js performans | `react-best-practices` |
| React komponent mimarisi/kompozisyon | `composition-patterns` |

## Zincirleme örnekleri
- "Roademi landing'i premium yap" → `soft-skill` (üret) → `impeccable` (cila) → `emilkowal-animations` (mikro-animasyon)
- "Login sayfasını yeniden tasarla" → `redesign-skill` (audit+yeniden) → `web-design-guidelines` (denetim)
- "Önce nasıl görüneceğini göster" → `superdesign` (mockup) → onay → stil skill'iyle kodla

Not: Skill'ler örtüşebilir; aynı anda 2-3'ten fazlasını çağırma — en uygun 1 stil + (opsiyonel) 1 denetim/animasyon yeter.
