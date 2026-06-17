# מדריך Supabase — אפליקציית ON BOARD
### חיבור בקאנד מלא — שלב אחר שלב

---

## מה הכנו עבורך

| קובץ | תוכן |
|------|------|
| `01_create_tables.sql` | יצירת כל 11 הטבלאות + Triggers אוטומטיים |
| `02_rls_policies.sql` | הרשאות Row Level Security לכל טבלה |
| `03_seed_data.sql` | נתוני דוגמה עם סטודנט, קורסים, מבחנים ומשמרות |

---

## שלב 1 — פתח חשבון Supabase

1. כנס לאתר [supabase.com](https://supabase.com) ולחץ **Start your project**
2. הירשם עם חשבון GitHub או Google
3. צור **Organization** (כל שם שתרצה)
4. לחץ **New Project** ומלא:
   - **Project name:** `on-board`
   - **Database password:** בחר סיסמה חזקה ושמור אותה!
   - **Region:** בחר את האזור הקרוב אליך
5. לחץ **Create new project** וחכה כדקה

---

## שלב 2 — אסוף את מפתחות ה-API

תצטרך שני ערכים לחיבור הפרונטאנד:

### מפתח ה-API (Publishable Key):
1. לחץ על **Settings** (גלגל שיניים, תחתית הסרגל השמאלי)
2. לחץ **API Keys**
3. העתק את **Publishable key** (anon public)

### כתובת הפרויקט (Project URL):
1. לחץ על **Integrations** (פאזל) בסרגל השמאלי
2. לחץ **Data API**
3. העתק את **API URL** (נראה כך: `https://xxxxx.supabase.co`)

> 💾 **שמור את שני הערכים** — תצטרך אותם בשלב 5

---

## שלב 3 — צור את הטבלאות

1. לחץ על **SQL Editor** בסרגל השמאלי
2. פתח את הקובץ `01_create_tables.sql` שהכנו
3. **העתק את כל התוכן** ← הדבק ב-SQL Editor ← לחץ **Run**
4. אמור להופיע: `Success. No rows returned`

✅ עכשיו יש לך 11 טבלאות + Triggers אוטומטיים

---

## שלב 4 — הגדר הרשאות RLS

1. עדיין ב-SQL Editor
2. פתח את הקובץ `02_rls_policies.sql`
3. **העתק את כל התוכן** ← הדבק ← לחץ **Run**

✅ עכשיו כל משתמש רואה רק את הנתונים שלו

---

## שלב 5 — צור משתמש בדיקה

1. לחץ על **Authentication** בסרגל השמאלי
2. לחץ **Users** ← **Add User** ← **Create New User**
3. מלא:
   - Email: `shachar@onboard.com`
   - Password: `Test1234!`
4. לחץ **Create User**
5. **העתק את ה-UUID** של המשתמש שנוצר (נראה כך: `a1b2c3d4-...`)

---

## שלב 6 — הכנס נתוני דוגמה

1. פתח את הקובץ `03_seed_data.sql`
2. בשורה הבאה, **החלף** `'YOUR_USER_UUID'` ב-UUID שהעתקת:
   ```sql
   v_user_id UUID := 'YOUR_USER_UUID';  -- <-- פה
   ```
3. העתק את כל הקובץ ← הדבק ב-SQL Editor ← לחץ **Run**

✅ עכשיו יש לך: פרופיל, 3 קורסים, מבחנים, משמרות, מטלות, אילוצים, תובנות והתראות

---

## שלב 7 — בדוק שהכל עובד

לך ל-**Table Editor** ובדוק שכל הטבלאות הבאות מכילות נתונים:

- [ ] `profiles` — 1 שורה
- [ ] `courses` — 3 שורות
- [ ] `exams` — 3 שורות
- [ ] `workplaces` — 1 שורה
- [ ] `shifts` — 3 שורות (כולל אחת מסומנת כהתנגשות!)
- [ ] `study_sessions` — 3 שורות
- [ ] `assignments` — 3 שורות
- [ ] `smart_constraints` — 3 שורות
- [ ] `insights` — 3 שורות
- [ ] `notifications` — 2 שורות

---

## שלב 8 — חבר את הפרונטאנד

בקבצי ה-HTML שלך (`onboard.html` ו-`onboard-web.html`), הוסף לחלק ה-`<head>` את הקוד הבא:

```html
<!-- Supabase Client -->
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
<script>
  const SUPABASE_URL = 'https://YOUR_PROJECT_URL.supabase.co';   // ← החלף
  const SUPABASE_ANON_KEY = 'YOUR_ANON_KEY';                     // ← החלף

  const { createClient } = supabase;
  const db = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
</script>
```

אחרי זה, קריאה לנתונים מהבקאנד תיראה כך:
```javascript
// דוגמה: שליפת הקורסים של המשתמש המחובר
const { data: courses, error } = await db
  .from('courses')
  .select('*')
  .eq('is_active', true);

if (error) console.error(error);
else console.log(courses); // מערך של קורסים
```

---

## מבנה הטבלאות — תזכורת מהירה

```
auth.users (מנוהל ע"י Supabase)
    │
    ├── profiles (1:1)
    ├── courses (1:N)
    │       ├── exams (1:N)
    │       ├── assignments (1:N)
    │       ├── syllabuses (1:1)
    │       └── study_sessions (1:N)
    ├── workplaces (1:N)
    │       └── shifts (1:N)
    ├── smart_constraints (1:N)
    ├── insights (1:N) ← נוצר ע"י AI בלבד
    └── notifications (1:N) ← נוצר ע"י System בלבד
```

---

## שאלות נפוצות

**שאלה: למה הטבלה נקראת `smart_constraints` ולא `constraints`?**
כי `constraints` היא מילה שמורה ב-SQL שמשמשת להגדרת חוקי מסד נתונים. שם הטבלה `smart_constraints` זהה מבחינה לוגית.

**שאלה: למה אין פוליסת INSERT ל-`insights` ו-`notifications`?**
כי לפי המשך המטלות, תובנות והתראות נוצרות אוטומטית ע"י ה-AI/System — לא ע"י המשתמש. בעתיד תצטרך להשתמש ב-Service Role Key (מפתח מיוחד בצד השרת) להכנסת שורות לטבלאות אלו.

**שאלה: איך משתמש נוצר אוטומטית בטבלת `profiles`?**
הגדרנו Trigger בשם `on_auth_user_created` שרץ אוטומטית בכל פעם שמשתמש חדש נרשם — כך לא תצטרך לדאוג לזה בקוד.

---

*הוכן עבור אפליקציית ON BOARD — מודול 8: Backend Development*
