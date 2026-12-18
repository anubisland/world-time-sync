# توقيت العالم الذكي | World Time Sync (AnubisLand)

تطبيق ويب ذكي ومتكامل (PWA) لتحديد ومقارنة التوقيت بين مدن العالم في لحظة واحدة، مع مخطط اجتماعات ذكي على مدار 24 ساعة.

## المميزات الرئيسية
- **الوقت المباشر والوقت المخصص**: اعرض التوقيت الحالي مباشرة أو أدخل أي تاريخ ووقت في المدينة المرجعية لترى التوقيت المقابل في جميع المدن المختارة.
- **شريط التمرير الذكي (24 ساعة)**: اسحب الشريط لتجربة أي ساعة في اليوم ومراقبة تغيّر التوقيت والنهار والليل فوراً.
- **مخطط الاجتماعات الذكي (24-Hour Matrix)**: مصفوفة بصرية تكشف "الأوقات الذهبية المشتركة" التي يكون فيها الجميع في ساعات العمل، مع إمكانية الضغط على أي ساعة لتطبيقها فوراً.
- **بطاقات ملونة وتفاعلية**: كل مدينة ببطاقة ملونة تعرض التوقيت (12/24 ساعة)، التاريخ، فرق الساعات، حالة اليوم (أمس/نفس اليوم/غداً)، التوقيت الصيفي (DST)، وحالة النهار والعمل.
- **ثنائي اللغة ومظهر فاتح/داكن**: دعم كامل للغة العربية (RTL) والإنجليزية (LTR)، مع مظهر فاتح وداكن واختيار نوع وحجم الخط.
- **تطبيق ويب تقدمي (PWA)**: قابل للتثبيت على الهاتف أو الحاسوب ويعمل بدون إنترنت.

---
تطوير شركة **AnubisLand**

## Hosting

Served at https://world-time.elwazir.org (self-hosted). Deploy with `scripts/deploy_elwazir.sh`.

## Run locally

No build step or dependencies — it is a plain static site:

```bash
python3 -m http.server 8080   # then open http://localhost:8080/
```

## Deploy

`scripts/deploy_elwazir.sh` copies the runtime files (`index.html`, `styles.css`, `manifest.json`, `sw.js`, `js/`, `icons/`) to the server over Cloudflare Access SSH. When changing cached assets, bump `CACHE_NAME` in `sw.js` (and the `styles.css?v=` query) so installed PWAs pick up the update.
