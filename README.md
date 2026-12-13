# Portable Agent Skills

دو Skill عمومی و قابل‌استفاده بین ابزارهای کدنویسی هوش مصنوعی. این نسخه برای **Codex، Chat On Steroids و Antigravity** آماده شده و به Gemini API، مدل‌های Gemini، Nano Banana یا کلید `GEMINI_API_KEY` وابسته نیست.

## مهارت‌ها

| Skill | کاربرد |
|---|---|
| [`frontend-design`](skills/frontend-design/SKILL.md) | طراحی و پیاده‌سازی رابط‌های وب حرفه‌ای؛ جهت بصری، ترکیب‌بندی، تایپوگرافی، رنگ، تصاویر، حرکت، واکنش‌گرایی و بازبینی بصری صفحه در دسکتاپ و موبایل. |
| [`deep-research`](skills/deep-research/SKILL.md) | پژوهش چندمرحله‌ای و چندعاملی؛ تقسیم موضوع به مسیرهای مستقل، بررسی منابع اولیه، راستی‌آزمایی و ترکیب گزارش مستند. در نبود ابزار Agent نیز به جست‌وجوی مستقیم برمی‌گردد. |

## نصب سریع در ویندوز

PowerShell را باز کن و این دستور را اجرا کن:

```powershell
irm https://raw.githubusercontent.com/Hosein-Javadi/agent-skills/main/install.ps1 | iex
```

این دستور هر دو Skill را در مسیرهای سراسری زیر نصب یا به‌روزرسانی می‌کند:

- Codex: `%USERPROFILE%\.codex\skills`
- Shared Agent Skills: `%USERPROFILE%\.agents\skills`
- Chat On Steroids: `%APPDATA%\chat-on-steroids\skills`
- Antigravity: `%USERPROFILE%\.gemini\antigravity\skills`

نصب فقط پوشه‌های همین دو Skill را ایجاد/به‌روزرسانی می‌کند و به Skillهای دیگر دست نمی‌زند. برای بارگذاری، برنامه یا نشست Agent را ببند و دوباره باز کن؛ بعد از راه‌اندازی مجدد ویندوز، فایل‌ها در مسیرهای دائمی باقی می‌مانند و نصب مجدد لازم نیست.

## نصب انتخابی

اگر مخزن را Clone کرده‌ای:

```powershell
.\install.ps1 -Targets Codex,ChatOnSteroids
.\install.ps1 -Targets Antigravity
.\install.ps1 -Targets SharedAgents
```

گزینه‌های معتبر: `Codex`، `SharedAgents`، `ChatOnSteroids` و `Antigravity`.

## بررسی نصب

```powershell
$roots = @(
  "$HOME\.codex\skills",
  "$HOME\.agents\skills",
  "$env:APPDATA\chat-on-steroids\skills",
  "$HOME\.gemini\antigravity\skills"
)
foreach ($root in $roots) {
  foreach ($skill in @('frontend-design', 'deep-research')) {
    $file = Join-Path $root "$skill\SKILL.md"
    if (Test-Path $file) { "OK  $file" } else { "--  $file" }
  }
}
```

## به‌روزرسانی

همان دستور نصب سریع را دوباره اجرا کن. اسکریپت نسخه فعلی مخزن را می‌گیرد و فقط دو Skill مدیریت‌شده را به‌روزرسانی می‌کند.

## منبع و انتخاب Skillها

منبع اولیه: [google-gemini/demolab](https://github.com/google-gemini/demolab)، مجوز Apache-2.0.

- `deep-research` عمومی است و به API یا مدل خاصی وابسته نیست.
- `gemini-frontend-design` از نظر محتوای دستورالعمل طراحی قابل‌حمل است؛ در این مخزن با نام عمومی `frontend-design` بسته‌بندی شده و وابستگی یا دستور اختصاصی Gemini ندارد.
- `nano-banana-parallax` عمداً نصب نشده، چون مستقیماً به Gemini Nano Banana، SDK رسمی `@google/genai` و متغیر `GEMINI_API_KEY` وابسته است.

متن Skillها با حفظ مجوز Apache-2.0 برای نصب چندعاملی عمومی‌سازی شده‌اند. تغییرات سازگاری در این مخزن مستند شده‌اند.
