**[חלק 3: הגדרת תכונות (Attributes)]{dir="rtl"}**

**[טבלאות ישויות - אפליקציית On Board]{dir="rtl"}**

[לכל ישות שזיהיתי, רשמתי את המידע שצריך לשמור עליה.]{dir="rtl"}

[כל תכונה תהפוך לעמודה בטבלה של בסיס הנתונים.]{dir="rtl"}

**[מקרא סוגי נתונים:]{dir="rtl"}**

[• Text --- טקסט (שם, תיאור, כתובת)]{dir="rtl"}

[• Number --- מספר (מחיר, דירוג, כמות)]{dir="rtl"}

[• Boolean --- כן/לא (פעיל, מפורסם, מאומת)]{dir="rtl"}

[• Date --- תאריך/שעה (נוצר ב-, עודכן ב-)]{dir="rtl"}

[• URL --- קישור (תמונת פרופיל, קובץ מצורף)]{dir="rtl"}

[• UUID --- מזהה ייחודי (PK = Primary Key, FK = Foreign Key)]{dir="rtl"}

[ישות 1: User (משתמש)]{dir="rtl"}
=================================

*[הישות המרכזית - הסטודנט שמשתמש באפליקציה]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של המשתמש]{dir="rtl"}    **[לא]{dir="rtl"}**
  **[email]{dir="rtl"}**                   [Text]{dir="rtl"}                       [אימייל להתחברות]{dir="rtl"}          **[כן]{dir="rtl"}**
  **[password\_hash]{dir="rtl"}**          [Text]{dir="rtl"}                       [סיסמה מוצפנת]{dir="rtl"}             **[לא]{dir="rtl"}**
  **[full\_name]{dir="rtl"}**              [Text]{dir="rtl"}                       [שם מלא של המשתמש]{dir="rtl"}         **[כן]{dir="rtl"}**
  **[profile\_picture\_url]{dir="rtl"}**   [URL]{dir="rtl"}                        [קישור לתמונת פרופיל]{dir="rtl"}      **[כן]{dir="rtl"}**
  **[academic\_institution]{dir="rtl"}**   [Text]{dir="rtl"}                       [מוסד לימודים]{dir="rtl"}             **[כן]{dir="rtl"}**
  **[role\_at\_work]{dir="rtl"}**          [Text]{dir="rtl"}                       [תפקיד (נהג/מוקדן/חובש)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[is\_premium]{dir="rtl"}**             [Boolean]{dir="rtl"}                    [האם מנוי פרו?]{dir="rtl"}            **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי המשתמש נרשם]{dir="rtl"}          **[לא]{dir="rtl"}**
  **[updated\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [עדכון אחרון של הרשומה]{dir="rtl"}    **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ------------------------------------- -----------------------------

[ישות 2: Course (קורס)]{dir="rtl"}
==================================

*[קורס אקדמי שהסטודנט לומד בסמסטר נתון]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                        **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של הקורס]{dir="rtl"}             **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל הקורס - מקושר ל-User]{dir="rtl"}         **[לא]{dir="rtl"}**
  **[name]{dir="rtl"}**                    [Text]{dir="rtl"}                       [שם הקורס (לדוגמה: מערכות מידע)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[semester]{dir="rtl"}**                [Text]{dir="rtl"}                       [סמסטר (א/ב/קיץ)]{dir="rtl"}                  **[כן]{dir="rtl"}**
  **[credits]{dir="rtl"}**                 [Number]{dir="rtl"}                     [נקודות זכות בקורס]{dir="rtl"}                **[כן]{dir="rtl"}**
  **[color\_tag]{dir="rtl"}**              [Text]{dir="rtl"}                       [צבע לזיהוי ויזואלי ביומן]{dir="rtl"}         **[כן]{dir="rtl"}**
  **[difficulty\_level]{dir="rtl"}**       [Number]{dir="rtl"}                     [רמת קושי (1-5)]{dir="rtl"}                   **[כן]{dir="rtl"}**
  **[lecturer\_name]{dir="rtl"}**          [Text]{dir="rtl"}                       [שם המרצה]{dir="rtl"}                         **[כן]{dir="rtl"}**
  **[is\_active]{dir="rtl"}**              [Boolean]{dir="rtl"}                    [האם הקורס פעיל בסמסטר הנוכחי]{dir="rtl"}     **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצר הקורס]{dir="rtl"}                   **[לא]{dir="rtl"}**
  **[updated\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [עדכון אחרון]{dir="rtl"}                      **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------

[ישות 3: Exam (מבחן)]{dir="rtl"}
================================

*[מבחן בקורס מסוים - האירוע הכי קריטי לאלגוריתם ה-AI]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ---------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                         **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של המבחן]{dir="rtl"}              **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל המבחן - מקושר ל-User]{dir="rtl"}          **[לא]{dir="rtl"}**
  **[course\_id]{dir="rtl"}**              [UUID (FK)]{dir="rtl"}                  [הקורס של המבחן - מקושר ל-Course]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[title]{dir="rtl"}**                   [Text]{dir="rtl"}                       [כותרת המבחן (מועד א\'/ב\')]{dir="rtl"}        **[כן]{dir="rtl"}**
  **[exam\_date]{dir="rtl"}**              [Date]{dir="rtl"}                       [תאריך המבחן]{dir="rtl"}                       **[כן]{dir="rtl"}**
  **[start\_time]{dir="rtl"}**             [Date]{dir="rtl"}                       [שעת התחלת המבחן]{dir="rtl"}                   **[כן]{dir="rtl"}**
  **[duration\_minutes]{dir="rtl"}**       [Number]{dir="rtl"}                     [משך המבחן בדקות]{dir="rtl"}                   **[כן]{dir="rtl"}**
  **[location]{dir="rtl"}**                [Text]{dir="rtl"}                       [מיקום (בניין, מספר חדר)]{dir="rtl"}           **[כן]{dir="rtl"}**
  **[weight\_in\_grade]{dir="rtl"}**       [Number]{dir="rtl"}                     [משקל בציון הסופי (%)]{dir="rtl"}              **[כן]{dir="rtl"}**
  **[exam\_type]{dir="rtl"}**              [Text]{dir="rtl"}                       [סוג (סופי/ביניים/בוחן)]{dir="rtl"}            **[כן]{dir="rtl"}**
  **[is\_completed]{dir="rtl"}**           [Boolean]{dir="rtl"}                    [האם המבחן בוצע כבר]{dir="rtl"}                **[כן]{dir="rtl"}**
  **[grade]{dir="rtl"}**                   [Number]{dir="rtl"}                     [ציון שהתקבל (לאחר המבחן)]{dir="rtl"}          **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצרה הרשומה]{dir="rtl"}                  **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ---------------------------------------------- -----------------------------

[ישות 4: Shift (משמרת עבודה)]{dir="rtl"}
========================================

*[משמרת עבודה במד\"א - הנתון המרכזי לזיהוי התנגשויות]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                        **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של המשמרת]{dir="rtl"}            **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל המשמרת - מקושר ל-User]{dir="rtl"}        **[לא]{dir="rtl"}**
  **[workplace\_id]{dir="rtl"}**           [UUID (FK)]{dir="rtl"}                  [מקום עבודה - מקושר ל-Workplace]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[shift\_type]{dir="rtl"}**             [Text]{dir="rtl"}                       [סוג משמרת (בוקר/ערב/לילה)]{dir="rtl"}        **[כן]{dir="rtl"}**
  **[start\_datetime]{dir="rtl"}**         [Date]{dir="rtl"}                       [תאריך ושעת התחלה]{dir="rtl"}                 **[כן]{dir="rtl"}**
  **[end\_datetime]{dir="rtl"}**           [Date]{dir="rtl"}                       [תאריך ושעת סיום]{dir="rtl"}                  **[כן]{dir="rtl"}**
  **[role]{dir="rtl"}**                    [Text]{dir="rtl"}                       [תפקיד במשמרת (נהג/חובש)]{dir="rtl"}          **[כן]{dir="rtl"}**
  **[hourly\_rate]{dir="rtl"}**            [Number]{dir="rtl"}                     [שכר לשעה במשמרת זו]{dir="rtl"}               **[לא]{dir="rtl"}**
  **[status]{dir="rtl"}**                  [Text]{dir="rtl"}                       [סטטוס (מאושר/בהמתנה/בוטל)]{dir="rtl"}        **[כן]{dir="rtl"}**
  **[is\_conflict\_flagged]{dir="rtl"}**   [Boolean]{dir="rtl"}                    [האם ה-AI סימן התנגשות]{dir="rtl"}            **[כן]{dir="rtl"}**
  **[notes]{dir="rtl"}**                   [Text]{dir="rtl"}                       [הערות אישיות על המשמרת]{dir="rtl"}           **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי הוזנה המשמרת]{dir="rtl"}                 **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------

[ישות 5: StudySession (חלון לימוד)]{dir="rtl"}
==============================================

*[סשן לימוד מתוכנן - יכול להיות ידני או מומלץ ע\"י ה-AI]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                      **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של הסשן]{dir="rtl"}            **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל הסשן - מקושר ל-User]{dir="rtl"}        **[לא]{dir="rtl"}**
  **[course\_id]{dir="rtl"}**              [UUID (FK)]{dir="rtl"}                  [קורס ללמידה - מקושר ל-Course]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[start\_datetime]{dir="rtl"}**         [Date]{dir="rtl"}                       [תאריך ושעת התחלה]{dir="rtl"}               **[כן]{dir="rtl"}**
  **[end\_datetime]{dir="rtl"}**           [Date]{dir="rtl"}                       [תאריך ושעת סיום]{dir="rtl"}                **[כן]{dir="rtl"}**
  **[ai\_recommended]{dir="rtl"}**         [Boolean]{dir="rtl"}                    [האם הומלץ ע\"י AI]{dir="rtl"}              **[כן]{dir="rtl"}**
  **[topic]{dir="rtl"}**                   [Text]{dir="rtl"}                       [נושא הלימוד]{dir="rtl"}                    **[כן]{dir="rtl"}**
  **[is\_completed]{dir="rtl"}**           [Boolean]{dir="rtl"}                    [האם הסשן בוצע]{dir="rtl"}                  **[כן]{dir="rtl"}**
  **[effectiveness\_score]{dir="rtl"}**    [Number]{dir="rtl"}                     [ציון יעילות (1-10)]{dir="rtl"}             **[כן]{dir="rtl"}**
  **[fatigue\_level]{dir="rtl"}**          [Number]{dir="rtl"}                     [רמת עייפות בסשן (1-10)]{dir="rtl"}         **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצר הסשן]{dir="rtl"}                  **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ------------------------------------------- -----------------------------

[ישות 6: Assignment (מטלה)]{dir="rtl"}
======================================

*[מטלה/עבודה בקורס עם תאריך הגשה]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                      **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של המטלה]{dir="rtl"}           **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל המטלה - מקושר ל-User]{dir="rtl"}       **[לא]{dir="rtl"}**
  **[course\_id]{dir="rtl"}**              [UUID (FK)]{dir="rtl"}                  [קורס שייך - מקושר ל-Course]{dir="rtl"}     **[כן]{dir="rtl"}**
  **[title]{dir="rtl"}**                   [Text]{dir="rtl"}                       [כותרת המטלה]{dir="rtl"}                    **[כן]{dir="rtl"}**
  **[description]{dir="rtl"}**             [Text]{dir="rtl"}                       [תיאור מפורט של המטלה]{dir="rtl"}           **[כן]{dir="rtl"}**
  **[due\_date]{dir="rtl"}**               [Date]{dir="rtl"}                       [תאריך הגשה]{dir="rtl"}                     **[כן]{dir="rtl"}**
  **[weight\_in\_grade]{dir="rtl"}**       [Number]{dir="rtl"}                     [משקל בציון הסופי (%)]{dir="rtl"}           **[כן]{dir="rtl"}**
  **[estimated\_hours]{dir="rtl"}**        [Number]{dir="rtl"}                     [שעות מוערכות להשלמה]{dir="rtl"}            **[כן]{dir="rtl"}**
  **[is\_completed]{dir="rtl"}**           [Boolean]{dir="rtl"}                    [האם בוצעה]{dir="rtl"}                      **[כן]{dir="rtl"}**
  **[priority]{dir="rtl"}**                [Text]{dir="rtl"}                       [עדיפות (גבוהה/בינונית/נמוכה)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצרה המטלה]{dir="rtl"}                **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ------------------------------------------- -----------------------------

[ישות 7: Syllabus (סילבוס)]{dir="rtl"}
======================================

*[קובץ PDF של סילבוס הקורס - נסרק ומנותח ע\"י AI]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                            **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של הסילבוס]{dir="rtl"}               **[לא]{dir="rtl"}**
  **[course\_id]{dir="rtl"}**              [UUID (FK)]{dir="rtl"}                  [הקורס - מקושר ל-Course]{dir="rtl"}               **[כן]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [מי העלה - מקושר ל-User]{dir="rtl"}               **[לא]{dir="rtl"}**
  **[file\_url]{dir="rtl"}**               [URL]{dir="rtl"}                        [קישור לקובץ PDF ב-Supabase Storage]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[file\_name]{dir="rtl"}**              [Text]{dir="rtl"}                       [שם הקובץ המקורי]{dir="rtl"}                      **[כן]{dir="rtl"}**
  **[extracted\_text]{dir="rtl"}**         [Text]{dir="rtl"}                       [טקסט שחולץ ע\"י AI]{dir="rtl"}                   **[לא]{dir="rtl"}**
  **[upload\_date]{dir="rtl"}**            [Date]{dir="rtl"}                       [מתי הועלה הקובץ]{dir="rtl"}                      **[כן]{dir="rtl"}**
  **[ai\_processed]{dir="rtl"}**           [Boolean]{dir="rtl"}                    [האם ה-AI סיים לנתח]{dir="rtl"}                   **[לא]{dir="rtl"}**
  **[file\_size\_kb]{dir="rtl"}**          [Number]{dir="rtl"}                     [גודל הקובץ ב-KB]{dir="rtl"}                      **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------

[ישות 8: Workplace (מקום עבודה)]{dir="rtl"}
===========================================

*[מקום עבודה של המשתמש - מאפשר תמיכה במספר מקומות עבודה]{dir="rtl"}*

  ------------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**      **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                        **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                         [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של מקום העבודה]{dir="rtl"}       **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                   [UUID (FK)]{dir="rtl"}                  [בעל הרשומה - מקושר ל-User]{dir="rtl"}        **[לא]{dir="rtl"}**
  **[name]{dir="rtl"}**                       [Text]{dir="rtl"}                       [שם מקום העבודה (לדוגמה: מד\"א)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[base\_hourly\_rate]{dir="rtl"}**         [Number]{dir="rtl"}                     [שכר בסיס לשעה]{dir="rtl"}                    **[כן]{dir="rtl"}**
  **[night\_shift\_multiplier]{dir="rtl"}**   [Number]{dir="rtl"}                     [מכפיל למשמרות לילה (1.5)]{dir="rtl"}         **[כן]{dir="rtl"}**
  **[address]{dir="rtl"}**                    [Text]{dir="rtl"}                       [כתובת מקום העבודה]{dir="rtl"}                **[כן]{dir="rtl"}**
  **[is\_active]{dir="rtl"}**                 [Boolean]{dir="rtl"}                    [האם פעיל כיום]{dir="rtl"}                    **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**                [Date]{dir="rtl"}                       [מתי נוסף]{dir="rtl"}                         **[לא]{dir="rtl"}**
  ------------------------------------------- --------------------------------------- --------------------------------------------- -----------------------------

[ישות 9: Constraint (אילוץ חכם)]{dir="rtl"}
===========================================

*[חוקים אישיים שמזינים את ה-AI - הליבה של אלגוריתם הזיהוי]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- -------------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                             **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של האילוץ]{dir="rtl"}                 **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל האילוץ - מקושר ל-User]{dir="rtl"}             **[לא]{dir="rtl"}**
  **[constraint\_type]{dir="rtl"}**        [Text]{dir="rtl"}                       [סוג (no\_shift\_before\_exam וכו\')]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[title]{dir="rtl"}**                   [Text]{dir="rtl"}                       [כותרת האילוץ]{dir="rtl"}                          **[כן]{dir="rtl"}**
  **[description]{dir="rtl"}**             [Text]{dir="rtl"}                       [תיאור האילוץ]{dir="rtl"}                          **[כן]{dir="rtl"}**
  **[is\_active]{dir="rtl"}**              [Boolean]{dir="rtl"}                    [האם האילוץ פעיל]{dir="rtl"}                       **[כן]{dir="rtl"}**
  **[value]{dir="rtl"}**                   [Number]{dir="rtl"}                     [ערך מספרי (שעות מנוחה מינ\')]{dir="rtl"}          **[כן]{dir="rtl"}**
  **[severity]{dir="rtl"}**                [Text]{dir="rtl"}                       [חומרה (warning/blocking)]{dir="rtl"}              **[כן]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי הוגדר האילוץ]{dir="rtl"}                      **[לא]{dir="rtl"}**
  **[updated\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [עדכון אחרון]{dir="rtl"}                           **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- -------------------------------------------------- -----------------------------

[ישות 10: Insight (תובנה)]{dir="rtl"}
=====================================

*[תובנה אוטומטית של ה-AI המוצגת באנליטיקס]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                            **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של התובנה]{dir="rtl"}                **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [בעל התובנה - מקושר ל-User]{dir="rtl"}            **[לא]{dir="rtl"}**
  **[insight\_type]{dir="rtl"}**           [Text]{dir="rtl"}                       [סוג (study\_pattern/work\_balance)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[title]{dir="rtl"}**                   [Text]{dir="rtl"}                       [כותרת התובנה]{dir="rtl"}                         **[כן]{dir="rtl"}**
  **[content]{dir="rtl"}**                 [Text]{dir="rtl"}                       [תוכן התובנה (טקסט מלא)]{dir="rtl"}               **[כן]{dir="rtl"}**
  **[relevance\_score]{dir="rtl"}**        [Number]{dir="rtl"}                     [רלוונטיות (1-10)]{dir="rtl"}                     **[לא]{dir="rtl"}**
  **[is\_read]{dir="rtl"}**                [Boolean]{dir="rtl"}                    [האם המשתמש קרא]{dir="rtl"}                       **[כן]{dir="rtl"}**
  **[is\_dismissed]{dir="rtl"}**           [Boolean]{dir="rtl"}                    [האם המשתמש הסתיר]{dir="rtl"}                     **[לא]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצרה התובנה]{dir="rtl"}                     **[כן]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ------------------------------------------------- -----------------------------

[ישות 11: Notification (התראה)]{dir="rtl"}
==========================================

*[התראות למשתמש - תזכורות, אזהרות והודעות]{dir="rtl"}*

  ---------------------------------------- --------------------------------------- ---------------------------------------------- -----------------------------
  **[שם התכונה (Attribute)]{dir="rtl"}**   **[סוג נתון (Data Type)]{dir="rtl"}**   **[תיאור]{dir="rtl"}**                         **[מוצג ב-UI?]{dir="rtl"}**
  **[id]{dir="rtl"}**                      [UUID (PK)]{dir="rtl"}                  [מזהה ייחודי של ההתראה]{dir="rtl"}             **[לא]{dir="rtl"}**
  **[user\_id]{dir="rtl"}**                [UUID (FK)]{dir="rtl"}                  [מקבל ההתראה - מקושר ל-User]{dir="rtl"}        **[לא]{dir="rtl"}**
  **[notification\_type]{dir="rtl"}**      [Text]{dir="rtl"}                       [סוג (conflict/reminder/insight)]{dir="rtl"}   **[כן]{dir="rtl"}**
  **[title]{dir="rtl"}**                   [Text]{dir="rtl"}                       [כותרת ההתראה]{dir="rtl"}                      **[כן]{dir="rtl"}**
  **[message]{dir="rtl"}**                 [Text]{dir="rtl"}                       [תוכן ההודעה]{dir="rtl"}                       **[כן]{dir="rtl"}**
  **[related\_entity\_type]{dir="rtl"}**   [Text]{dir="rtl"}                       [אילו ישות קשורה (Shift/Exam)]{dir="rtl"}      **[לא]{dir="rtl"}**
  **[related\_entity\_id]{dir="rtl"}**     [UUID]{dir="rtl"}                       [מזהה הישות הקשורה]{dir="rtl"}                 **[לא]{dir="rtl"}**
  **[is\_read]{dir="rtl"}**                [Boolean]{dir="rtl"}                    [האם נקראה]{dir="rtl"}                         **[כן]{dir="rtl"}**
  **[priority]{dir="rtl"}**                [Text]{dir="rtl"}                       [עדיפות (high/medium/low)]{dir="rtl"}          **[כן]{dir="rtl"}**
  **[scheduled\_for]{dir="rtl"}**          [Date]{dir="rtl"}                       [מתי לשלוח את ההתראה]{dir="rtl"}               **[לא]{dir="rtl"}**
  **[created\_at]{dir="rtl"}**             [Date]{dir="rtl"}                       [מתי נוצרה]{dir="rtl"}                         **[לא]{dir="rtl"}**
  ---------------------------------------- --------------------------------------- ---------------------------------------------- -----------------------------

[סיכום - שדות \'נסתרים\' שכל הישויות חולקות]{dir="rtl"}
=======================================================

[ישנם 4 שדות שחוזרים כמעט בכל הישויות (תכונות \'נסתרות\' שלא מוצגות
ב-UI):]{dir="rtl"}

  ------------------------------ --------------------------- ------------------------------------------------------------------
  **[שם השדה]{dir="rtl"}**       **[סוג נתון]{dir="rtl"}**   **[תיאור]{dir="rtl"}**
  **[id]{dir="rtl"}**            [UUID (PK)]{dir="rtl"}      [מזהה ייחודי לכל רשומה - נוצר אוטומטית ע\"י Supabase]{dir="rtl"}
  **[user\_id]{dir="rtl"}**      [UUID (FK)]{dir="rtl"}      [מי הבעלים של הרשומה - מקושר לטבלת users]{dir="rtl"}
  **[created\_at]{dir="rtl"}**   [Date]{dir="rtl"}           [מתי הרשומה נוצרה - נוצר אוטומטית]{dir="rtl"}
  **[updated\_at]{dir="rtl"}**   [Date]{dir="rtl"}           [מתי הרשומה עודכנה לאחרונה - נוצר אוטומטית]{dir="rtl"}
  ------------------------------ --------------------------- ------------------------------------------------------------------

*[💡 טיפ לעבודה ב-Supabase: ניתן להגדיר את created\_at ו-updated\_at
שיתעדכנו אוטומטית ע\"י Triggers, כך שלא צריך להזין אותם ידנית
בקוד.]{dir="rtl"}*
