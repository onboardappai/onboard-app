# הוראות הגשה — GitHub + Vercel

המסמך הזה מסביר בדיוק מה לעשות כדי לקבל את שני הקישורים הנדרשים להגשה (GitHub חי, ו-Vercel חי). כל קבצי הפרויקט כבר מוכנים בתיקייה הזו.

## שלב 1 — צור ריפו ב-GitHub

1. כנס ל-[github.com/new](https://github.com/new)
2. שם הריפו: `onboard-app` (או כל שם שתבחר)
3. השאר **ציבורי (Public)** — כך נדרש בהנחיות ההגשה
4. **אל תסמן** "Add a README file" (כי כבר יש לנו README מוכן)
5. לחץ **Create repository**

## שלב 2 — דחוף את הפרויקט (git push)

פתח טרמינל (Git Bash / Terminal) בתוך התיקייה הזו (`אפליקציה ON BOARD`) והרץ:

```bash
git init
git add .
git commit -m "ON BOARD - הגשת פרויקט גמר"
git branch -M main
git remote add origin https://github.com/USERNAME/onboard-app.git
git push -u origin main
```

> החלף את `USERNAME` בשם המשתמש שלך ב-GitHub. כתובת הריפו המדויקת מופיעה בדף שנפתח לאחר יצירת הריפו בשלב 1.

לאחר ה-push, קישור ה-GitHub שלך הוא: `https://github.com/USERNAME/onboard-app`

## שלב 3 — דיפלוי ב-Vercel

1. כנס ל-[vercel.com](https://vercel.com) והתחבר עם חשבון ה-GitHub שלך
2. לחץ **Add New… → Project**
3. בחר את הריפו `onboard-app` שיצרת בשלב 1
4. אין צורך בהגדרות build מיוחדות (זהו אתר סטטי — Vercel יזהה את `index.html` אוטומטית). השאר את כל השדות כברירת מחדל
5. לחץ **Deploy**

לאחר כדקה תקבל קישור חי בפורמט: `https://onboard-app-xxxx.vercel.app`

## שלב 4 — עדכן את ה-README

פתח את `README.md`, ובטבלה בראש הקובץ החלף את:
- `_להשלים לאחר הדיפלוי..._` בקישור ה-Vercel שקיבלת
- `_להשלים לאחר ה-push..._` בקישור ה-GitHub שלך

שמור, ועשה commit + push נוסף:

```bash
git add README.md
git commit -m "עדכון קישורים להגשה"
git push
```

## הערה לגבי Supabase

האפליקציה מחוברת בפועל ל-Supabase (Auth + כל ה-CRUD). מכיוון שזהו אתר סטטי ללא build step, **אי אפשר** להשתמש ב-Environment Variables של Vercel (אלו עובדות רק בזמן build, לא בקוד JS שרץ בדפדפן) — לכן מפתח ה-Anon Key מוגדר ישירות כקבוע (`SUPABASE_ANON_KEY`) בתוך `index.html`.

זה **בטוח ומקובל**: מפתח ה-Anon הוא מפתח ציבורי המיועד לחשיפה בצד הלקוח, וההגנה האמיתית על הנתונים מתבצעת ע"י Row Level Security (RLS) בבסיס הנתונים (ראה [`supabase/02_rls_policies.sql`](./supabase/02_rls_policies.sql)) — לא ע"י הסתרת המפתח.

לפני הדיפלוי, ודא ש-`index.html` מכיל את מפתח ה-Anon האמיתי (ולא את ה-placeholder `YOUR_ANON_KEY`) — ראה הוראות איתור המפתח ב-[`supabase/מדריך_supabase_onboard.md`](./supabase/מדריך_supabase_onboard.md) סעיף 8.
