# ON BOARD — Smart Schedule AI

אפליקציה לניהול לוח זמנים חכם לסטודנטים שגם עובדים (בעיקר כמתנדבי מד״א). האפליקציה מזהה אוטומטית התנגשויות בין משמרות עבודה לבין מבחנים ומטלות אקדמיות, ומספקת תובנות AI לאיזון עומסים בין עבודה, לימודים וחיים.

| | |
|---|---|
| **קישור לפרויקט חי (Vercel)** | [https://onboard-app-taupe.vercel.app](https://onboard-app-taupe.vercel.app) |
| **קישור ל-GitHub** | [https://github.com/onboardappai/onboard-app](https://github.com/onboardappai/onboard-app) |

---

## 1. הגדרת המוצר והערך

### הבעיה
סטודנטים שעובדים בצד (ובמיוחד מתנדבי מד״א הנדרשים למשמרות בשעות לא צפויות) מתקשים לתכנן את הזמן שלהם. משמרות עבודה מתנגשות לעיתים עם תקופות מבחנים, ואין כלי שמסתכל בו-זמנית גם על לוח הזמנים האקדמי וגם על לוח הזמנים בעבודה.

### הקהל
סטודנטים בהשכלה גבוהה (בדגש על האוניברסיטה הפתוחה ומסגרות לימוד גמישות) שמשלבים עבודה — בפרט מתנדבי/עובדי מד״א — לצד לימודים.

### הבידול
- זיהוי אוטומטי של **התנגשויות** בין משמרות לבין מבחנים/מטלות (`is_conflict_flagged`).
- **אילוצים חכמים** (Smart Constraints) שהמשתמש מגדיר באופן אישי (לדוגמה: "לא יותר מ-3 משמרות בשבוע בתקופת מבחנים") ומזינים את לוגיקת ההתראות.
- **תובנות AI** אוטומטיות על דפוסי לימוד ואיזון עומס, ולא רק יומן סטטי.
- ממשק מותאם עברית מלאה (RTL) הן בנייד והן בדסקטופ.

### מתחרים עקיפים
יומנים כלליים (Google Calendar, Apple Calendar) ואפליקציות ניהול משימות (Notion, Todoist) — אלו אינם מבינים את הקשר הסמנטי בין "משמרת לילה" ל"מבחן למחרת בבוקר", ואינם מציעים זיהוי התנגשויות ייעודי או אילוצים חכמים מותאמים לסטודנט-עובד.

---

## 2. עיצוב וחוויית משתמש (UI/UX)

האפליקציה נבנתה כממשק רספונסיבי יחיד (`index.html`) התומך גם בנייד וגם בדסקטופ (ראו `@media` breakpoints ב-1100px / 900px / 600px), בעברית מלאה ו-RTL.

מסכים עיקריים: התחברות, דשבורד יומי/שבועי, יומן מבחנים ומשמרות, ניהול קורסים, אילוצים חכמים, תובנות AI, התראות, והגדרות.

קבצי מקור היסטוריים (mockups נפרדים לנייד ולדסקטופ ממודול 6) נשמרו בתיקיית [`legacy/`](./legacy) לצורך מעקב אחרי תהליך העיצוב.

---

## 3. פונקציונליות ופרונט־אנד

מבנה Single-Page עם ניהול מסכים (`hidden-screen` / `visible-screen`), טבלת נתוני דמו פנימית (mock state) המדמה את תוכן בסיס הנתונים, ולוגיקת זיהוי התנגשויות בצד הלקוח.

טכנולוגיות: HTML5, CSS מותאם (Design Tokens / CSS Variables), JavaScript (Vanilla), גופנים מ-Google Fonts (Heebo, Inter).

---

## 4. בקאנד, מודל נתונים ו-ERD

הבקאנד מבוסס על **Supabase** (PostgreSQL + Auth + Row Level Security). מודל הנתונים כולל 11 ישויות:

`profiles · courses · exams · assignments · workplaces · shifts · study_sessions · syllabuses · smart_constraints · insights · notifications`

### תרשים ERD

![ERD Diagram](./docs/erd-diagram.png)

פירוט מלא של התכונות (Attributes) לכל ישות נמצא ב-[`docs/entity-tables.md`](./docs/entity-tables.md).

### הרשאות (RLS)

כל הטבלאות מוגנות ב-Row Level Security כך שמשתמש רואה ומשנה רק את הנתונים שלו (`auth.uid() = user_id`). הישויות `insights` ו-`notifications` נוצרות אך ורק על-ידי המערכת/AI ולא על-ידי המשתמש. פירוט מלא: [`docs/permissions.md`](./docs/permissions.md).

### קוד SQL

| קובץ | תיאור |
|---|---|
| [`supabase/01_create_tables.sql`](./supabase/01_create_tables.sql) | יצירת 11 הטבלאות + Triggers אוטומטיים |
| [`supabase/02_rls_policies.sql`](./supabase/02_rls_policies.sql) | פוליסות Row Level Security לכל טבלה |
| [`supabase/03_seed_data.sql`](./supabase/03_seed_data.sql) | נתוני דוגמה (פרופיל, קורסים, מבחנים, משמרות וכו') |

מדריך חיבור מלא שלב-אחר-שלב: [`supabase/מדריך_supabase_onboard.md`](./supabase/מדריך_supabase_onboard.md)

פרטי פרויקט Supabase ותיעוד מודול 8 המלא: [`docs/module8-backend-summary.md`](./docs/module8-backend-summary.md) (כולל צילומי מסך של בסיס הנתונים בתיקיית [`docs/screenshots/`](./docs/screenshots)).

**סטטוס נוכחי:** הבסיס נתונים מוקם ומאוכלס ב-Supabase (11 טבלאות + RLS + נתוני דוגמה), והחיבור בקוד הפרונט־אנד (`index.html`) ל-Supabase Client **בוצע בפועל**: מסך התחברות/הרשמה אמיתי (`Auth` object, Supabase Auth), וכל פעולות ה-CRUD (יצירה/עדכון/מחיקה/קריאה) של משמרות, מבחנים, שיעורי לימוד, קורסים, מטלות, מקומות עבודה ופרופיל המשתמש פועלות ישירות מול בסיס הנתונים האמיתי — ללא נתוני דמו. שלב חיבור מפתח ה-Anon Key מתועד ב-[`supabase/מדריך_supabase_onboard.md`](./supabase/מדריך_supabase_onboard.md) סעיף 8.

---

## 5. אינטגרציות ושירותים חיצוניים

| שירות | סוג | למה משמש | סטטוס |
|---|---|---|---|
| Supabase | בקאנד (Auth + PostgreSQL + RLS) | אימות משתמשים, אחסון כל 11 הטבלאות, הרשאות גישה | ✅ מוקם ומאוכלס; מחובר בפועל לפרונט־אנד (Auth + CRUD חי) |
| Google Fonts | CDN | גופנים (Heebo, Inter) לעיצוב הממשק | ✅ פעיל |
| Google Calendar Sync | אינטגרציה מתוכננת | סנכרון דו-כיווני של יומן (toggle קיים ב-UI: `googleSync`) | 🔜 מתוכנן — לא מומש בקוד |
| OpenAI / שירות AI | קריאת API | ניתוח דפוסי לימוד, יצירת "תובנות AI" (`insights`) וזיהוי התנגשויות חכם | 🔜 מתוכנן — כרגע מדומה בנתוני Seed |
| Supabase Edge Function | לוגיקת שרת | יועד להסתרת מפתחות API חיצוניים (כגון מפתח AI) בעת המימוש העתידי | 🔜 מתוכנן |

> סטטוס "מתוכנן" משקף בכנות את שלב הפיתוח הנוכחי של הפרויקט (לאחר מודול 8 — Backend), לפי תיעוד [`docs/module8-backend-summary.md`](./docs/module8-backend-summary.md).

---

## 6. דיפלוימנט ויציבות

הפרויקט הוא אתר סטטי (HTML/CSS/JS ללא build step), מתאים לדיפלוי ישיר ב-Vercel. הוראות מלאות לפעולה (git push + Vercel) נמצאות ב-[DEPLOY.md](./DEPLOY.md).

---

## 7. מבנה הריפו

```
.
├── index.html                  ← האפליקציה (גרסה רספונסיבית מאוחדת, נייד+דסקטופ)
├── legacy/                     ← mockups היסטוריים ממודול 6
│   ├── onboard-mobile-mockup.html
│   └── onboard-desktop-mockup.html
├── supabase/
│   ├── 01_create_tables.sql
│   ├── 02_rls_policies.sql
│   ├── 03_seed_data.sql
│   └── מדריך_supabase_onboard.md
├── docs/
│   ├── erd-diagram.png
│   ├── entity-tables.md
│   ├── permissions.md
│   ├── module8-backend-summary.md
│   └── screenshots/
├── README.md
└── DEPLOY.md
```

---

## טכנולוגיות

HTML5 · CSS3 (Custom Properties) · JavaScript (Vanilla) · Supabase (PostgreSQL, Auth, RLS) · Google Fonts · Vercel (Hosting)
