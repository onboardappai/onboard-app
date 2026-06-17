**ON BOARD**

Smart Schedule AI

**סיכום מטלה 8 --- Backend Development**

חיבור פרונטאנד לבקאנד באמצעות Supabase

תאריך: 25/05/2026

**1. רקע --- אפליקציית ON BOARD**

ON BOARD היא אפליקציה לניהול לוח זמנים חכם לסטודנטים שגם עובדים, בעיקר
כמתנדבי מד\"א. האפליקציה מזהה התנגשויות בין משמרות עבודה לבין מבחנים
ומטלות אקדמיות, ומספקת תובנות AI לאיזון עומסים.

בסיס הקוד כולל שני קבצי HTML: גרסה ניידת (onboard.html) וגרסה דסקטופ
(onboard-web.html), שנבנו במודול 6. מטלה 8 מחברת את הפרונטאנד הזה לבקאנד
אמיתי.

**2. מה בוצע במטלה**

**● הקמת פרויקט Supabase**

✓ נוצר פרויקט Supabase בשם \"onboardappai\'s Project\"

✓ הופעל חשבון חינמי (Free Tier) עם מסד נתונים PostgreSQL

✓ אותרו ה-API Key וה-Project URL לחיבור הפרונטאנד

**● יצירת 11 טבלאות לפי ה-ERD**

כל 11 הישויות שהוגדרו ב-ERD של מודול 7 הומרו לטבלאות אמיתיות:

  **שם הטבלה**             **תיאור**                                        **קשרים עיקריים**
  ------------------------ ------------------------------------------------ --------------------------
  **profiles**             פרופיל המשתמש --- פרטים אישיים ואקדמיים          One-to-One עם auth.users
  **courses**              קורסים אקדמיים של הסטודנט                        One-to-Many מ-User
  **exams**                מבחנים --- האירועים הקריטיים לאלגוריתם AI        One-to-Many מ-Course
  **assignments**          מטלות עם תאריכי הגשה                             One-to-Many מ-Course
  **workplaces**           מקומות עבודה (מד\"א וכו\')                       One-to-Many מ-User
  **shifts**               משמרות עבודה --- הנתון המרכזי לזיהוי התנגשויות   One-to-Many מ-Workplace
  **study\_sessions**      סשני לימוד --- ידניים ומומלצי AI                 One-to-Many מ-Course
  **syllabuses**           סילבוסים --- קבצי PDF שנסרקים ע\"י AI            One-to-One מ-Course
  **smart\_constraints**   אילוצים חכמים --- חוקים אישיים שמזינים את ה-AI   One-to-Many מ-User
  **insights**             תובנות AI --- נוצרות אוטומטית ע\"י המערכת        One-to-Many מ-User
  **notifications**        התראות --- תזכורות, אזהרות והודעות               One-to-Many מ-User

**● הגדרת פוליסות אבטחה (Row Level Security)**

לכל אחת מ-11 הטבלאות הוגדרו פוליסות RLS המבטיחות שכל משתמש רואה ויכול
לשנות אך ורק את הנתונים שלו עצמו:

✓ פוליסות SELECT --- כל משתמש מסנן לפי auth.uid() = user\_id

✓ פוליסות INSERT / UPDATE / DELETE --- מוגבלות לבעלים של הרשומה

✓ טבלאות insights ו-notifications --- ללא INSERT למשתמש רגיל (נוצרות
ע\"י System/AI בלבד)

✓ הטריגר on\_auth\_user\_created --- יצירת פרופיל אוטומטית עם כל הרשמה
חדשה

**● הכנסת נתוני דוגמה (Seed Data)**

נוצרו נתוני דוגמה ריאליסטיים עבור משתמש הבדיקה shachar\@onboard.com:

✓ פרופיל --- שחר לוי, האוניברסיטה הפתוחה, חובש/ת מד\"א

✓ 3 קורסים --- מערכות מידע, סטטיסטיקה, מבוא לפסיכולוגיה

✓ 3 מבחנים --- כולל מבחן עתידי בעוד 14 ימים ומבחן שכבר בוצע עם ציון

✓ 3 משמרות מד\"א --- כולל משמרת לילה המסומנת כהתנגשות עם מבחן
(is\_conflict\_flagged=true)

✓ 3 סשני לימוד --- חלקם מומלצי AI, אחד כבר בוצע עם ציון יעילות

✓ 3 מטלות --- בעדיפויות שונות, אחת שכבר הוגשה

✓ 3 אילוצים חכמים --- כגון \"לא יותר מ-3 משמרות בשבוע בתקופת מבחנים\"

✓ 3 תובנות AI ו-2 התראות --- כולל אזהרת התנגשות

**3. פרטי הפרויקט ב-Supabase**

  **שם הפרויקט**     onboardappai\'s Project
  ------------------ ------------------------------------------
  **Organization**   onboardappai\'s Org
  **Project ID**     nvgiwmiypfuddakctghn
  **Project URL**    https://nvgiwmiypfuddakctghn.supabase.co
  **משתמש בדיקה**    shachar\@onboard.com / Test1234!
  **UUID המשתמש**    aa7599c9-4228-4a7a-936c-ecaee47c59ff
  **סביבה**          Production (Free Tier)

**4. קבצים שנוצרו**

בתיקייה supabase/ בתוך תיקיית הפרויקט:

**01\_create\_tables.sql ---** יצירת 11 הטבלאות + Triggers אוטומטיים

**02\_rls\_policies.sql ---** פוליסות Row Level Security לכל הטבלאות

**03\_seed\_data.sql ---** נתוני דוגמה ריאליסטיים לכל הטבלאות

**מדריך\_supabase\_onboard.md ---** מדריך שלב-אחר-שלב בעברית לחיבור
הבקאנד

**5. שלב הבא --- חיבור הפרונטאנד**

כדי לחבר את קבצי ה-HTML לבקאנד, יש להוסיף לחלק ה-\<head\> של
onboard.html ו-onboard-web.html:

\<script
src=\"https://cdn.jsdelivr.net/npm/\@supabase/supabase-js\@2\"\>\</script\>\
\<script\>\
const db = supabase.createClient(\
\"https://nvgiwmiypfuddakctghn.supabase.co\",\
\"YOUR\_ANON\_KEY\"\
);\
\</script\>

את ANON KEY תמצא ב: Settings → API Keys → Publishable key.

מסמך זה הופק אוטומטית \| אפליקציית ON BOARD \| מודול 8 --- Backend
Development

צילומי מסך --- Supabase Dashboard
=================================

להלן צילומי מסך המראים את בסיס הנתונים לאחר יצירת כל הטבלאות והזנת נתוני
הדוגמה:

**1. סקירת כל 11 הטבלאות --- Table Editor**

![](media/image1.png){width="5.8in" height="4.64in"}

*כל 11 הטבלאות של אפליקציית ON BOARD --- schema: public*

**2. טבלת courses --- 3 קורסים לדוגמה**

![](media/image2.png){width="6.2in" height="3.6166666666666667in"}

*טבלת courses: מערכות מידע, סטטיסטיקה, מבוא לפסיכולוגיה --- 3 שורות, RLS
מופעל*

**3. טבלת shifts --- 3 משמרות כולל התנגשות**

![](media/image3.png){width="6.2in" height="2.5833333333333335in"}

*טבלת shifts: משמרת לילה עם is\_conflict\_flagged=true (מסומנת באדום)
--- זוהי פונקציית ה-AI המרכזית*
