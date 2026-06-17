-- ============================================================
-- ON BOARD — נתוני דוגמה (Seed Data)
-- הרץ קובץ זה שלישי, אחרי 01 ו-02
--
-- שלב נדרש לפני הרצה:
-- 1. לך ל-Authentication > Users > Add User > Create New User
-- 2. צור משתמש: shachar@onboard.com / Test1234!
-- 3. העתק את ה-UUID שלו
-- 4. החלף את כל המקומות שכתוב YOUR_USER_UUID בהמשך
-- ============================================================

-- החלף את הערך הבא ב-UUID של המשתמש שיצרת:
-- לדוגמה: 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'

DO $$
DECLARE
  v_user_id UUID := 'YOUR_USER_UUID';   -- <-- החלף כאן
  v_mda_id  UUID;
  v_course1 UUID;
  v_course2 UUID;
  v_course3 UUID;
  v_exam1   UUID;
  v_shift1  UUID;
BEGIN

-- ============================
-- PROFILES
-- ============================
INSERT INTO profiles (id, full_name, academic_institution, role_at_work, is_premium)
VALUES (
  v_user_id,
  'שחר לוי',
  'האוניברסיטה הפתוחה',
  'חובש/ת ומגיש/ת עזרה ראשונה',
  false
)
ON CONFLICT (id) DO UPDATE SET
  full_name = EXCLUDED.full_name,
  academic_institution = EXCLUDED.academic_institution,
  role_at_work = EXCLUDED.role_at_work;


-- ============================
-- WORKPLACES
-- ============================
INSERT INTO workplaces (id, user_id, name, base_hourly_rate, night_shift_multiplier, address, is_active)
VALUES (gen_random_uuid(), v_user_id, 'מד"א — תחנת תל אביב', 45.00, 1.5, 'רחוב הירקון 149, תל אביב', true)
RETURNING id INTO v_mda_id;


-- ============================
-- COURSES
-- ============================
INSERT INTO courses (id, user_id, name, semester, credits, color_tag, difficulty_level, lecturer_name, is_active)
VALUES (gen_random_uuid(), v_user_id, 'מערכות מידע', 'א', 4, '#2D5AFE', 3, 'ד"ר רונית כהן', true)
RETURNING id INTO v_course1;

INSERT INTO courses (id, user_id, name, semester, credits, color_tag, difficulty_level, lecturer_name, is_active)
VALUES (gen_random_uuid(), v_user_id, 'סטטיסטיקה', 'א', 3, '#FF9F43', 4, 'פרופ'' יוסי לוי', true)
RETURNING id INTO v_course2;

INSERT INTO courses (id, user_id, name, semester, credits, color_tag, difficulty_level, lecturer_name, is_active)
VALUES (gen_random_uuid(), v_user_id, 'מבוא לפסיכולוגיה', 'א', 3, '#10AC84', 2, 'ד"ר מיכל ברק', true)
RETURNING id INTO v_course3;


-- ============================
-- EXAMS
-- ============================
INSERT INTO exams (id, user_id, course_id, title, exam_date, start_time, duration_minutes, location, weight_in_grade, exam_type, is_completed)
VALUES (
  gen_random_uuid(), v_user_id, v_course1,
  'מבחן מועד א'' — מערכות מידע',
  CURRENT_DATE + 14,
  '09:00', 120,
  'בניין מדעים, אולם 201',
  60, 'final', false
) RETURNING id INTO v_exam1;

INSERT INTO exams (user_id, course_id, title, exam_date, start_time, duration_minutes, location, weight_in_grade, exam_type, is_completed)
VALUES (
  v_user_id, v_course2,
  'מבחן מועד א'' — סטטיסטיקה',
  CURRENT_DATE + 21,
  '14:00', 90,
  'בניין הומניטי, אולם 105',
  70, 'final', false
);

INSERT INTO exams (user_id, course_id, title, exam_date, start_time, duration_minutes, weight_in_grade, exam_type, is_completed, grade)
VALUES (
  v_user_id, v_course3,
  'בוחן אמצע סמסטר — מבוא לפסיכולוגיה',
  CURRENT_DATE - 7,
  '11:00', 60,
  30, 'midterm', true, 88
);


-- ============================
-- SHIFTS
-- ============================
-- משמרת שמתנגשת עם מבחן (ה-AI אמור לסמן אותה!)
INSERT INTO shifts (id, user_id, workplace_id, shift_type, start_datetime, end_datetime, role, hourly_rate, status, is_conflict_flagged, notes)
VALUES (
  gen_random_uuid(), v_user_id, v_mda_id,
  'לילה',
  (CURRENT_DATE + 13)::TIMESTAMPTZ + INTERVAL '22 hours',
  (CURRENT_DATE + 14)::TIMESTAMPTZ + INTERVAL '6 hours',
  'חובש',
  55.00,
  'approved',
  true,  -- מסומן כהתנגשות! (לילה לפני המבחן)
  'לילה לפני מבחן מערכות מידע — סומן כהתנגשות ע"י ה-AI'
) RETURNING id INTO v_shift1;

-- משמרת רגילה
INSERT INTO shifts (user_id, workplace_id, shift_type, start_datetime, end_datetime, role, hourly_rate, status, is_conflict_flagged)
VALUES (
  v_user_id, v_mda_id,
  'בוקר',
  (CURRENT_DATE + 3)::TIMESTAMPTZ + INTERVAL '6 hours',
  (CURRENT_DATE + 3)::TIMESTAMPTZ + INTERVAL '14 hours',
  'חובש', 45.00, 'approved', false
);

INSERT INTO shifts (user_id, workplace_id, shift_type, start_datetime, end_datetime, role, hourly_rate, status, is_conflict_flagged)
VALUES (
  v_user_id, v_mda_id,
  'ערב',
  (CURRENT_DATE + 6)::TIMESTAMPTZ + INTERVAL '14 hours',
  (CURRENT_DATE + 6)::TIMESTAMPTZ + INTERVAL '22 hours',
  'נהג', 48.00, 'approved', false
);


-- ============================
-- STUDY_SESSIONS
-- ============================
INSERT INTO study_sessions (user_id, course_id, start_datetime, end_datetime, ai_recommended, topic, is_completed, effectiveness_score, fatigue_level)
VALUES (
  v_user_id, v_course1,
  (CURRENT_DATE + 1)::TIMESTAMPTZ + INTERVAL '18 hours',
  (CURRENT_DATE + 1)::TIMESTAMPTZ + INTERVAL '21 hours',
  true, 'פרק 3 — מבני נתונים רלציוניים', false, NULL, NULL
);

INSERT INTO study_sessions (user_id, course_id, start_datetime, end_datetime, ai_recommended, topic, is_completed, effectiveness_score, fatigue_level)
VALUES (
  v_user_id, v_course2,
  (CURRENT_DATE + 2)::TIMESTAMPTZ + INTERVAL '17 hours',
  (CURRENT_DATE + 2)::TIMESTAMPTZ + INTERVAL '19 hours',
  false, 'תרגול שאלות מבחן — סטטיסטיקה', false, NULL, NULL
);

INSERT INTO study_sessions (user_id, course_id, start_datetime, end_datetime, ai_recommended, topic, is_completed, effectiveness_score, fatigue_level)
VALUES (
  v_user_id, v_course1,
  (CURRENT_DATE - 3)::TIMESTAMPTZ + INTERVAL '19 hours',
  (CURRENT_DATE - 3)::TIMESTAMPTZ + INTERVAL '21 hours',
  true, 'פרק 1-2 — מבוא ו-SQL בסיסי', true, 8, 3
);


-- ============================
-- ASSIGNMENTS
-- ============================
INSERT INTO assignments (user_id, course_id, title, description, due_date, weight_in_grade, estimated_hours, is_completed, priority)
VALUES (
  v_user_id, v_course1,
  'עבודת ERD — מערכות מידע',
  'לבנות ERD מלא עבור מערכת הזמנות מסעדה הכולל לפחות 5 ישויות',
  (CURRENT_DATE + 5)::TIMESTAMPTZ,
  20, 6.0, false, 'high'
);

INSERT INTO assignments (user_id, course_id, title, description, due_date, weight_in_grade, estimated_hours, is_completed, priority)
VALUES (
  v_user_id, v_course2,
  'שאלון תרגיל 4 — סטטיסטיקה',
  'לפתור 15 שאלות על רגרסיה לינארית ומתאם',
  (CURRENT_DATE + 10)::TIMESTAMPTZ,
  15, 3.0, false, 'medium'
);

INSERT INTO assignments (user_id, course_id, title, description, due_date, weight_in_grade, estimated_hours, is_completed, priority)
VALUES (
  v_user_id, v_course3,
  'סיכום פרקים 1-3 — פסיכולוגיה',
  'כתיבת סיכום של 1500 מילים על תיאוריות התפתחות',
  (CURRENT_DATE - 2)::TIMESTAMPTZ,
  10, 4.0, true, 'low'
);


-- ============================
-- SMART_CONSTRAINTS
-- ============================
INSERT INTO smart_constraints (user_id, constraint_type, title, description, is_active, value, severity)
VALUES (
  v_user_id,
  'no_shift_before_exam',
  'אל תאפשר משמרת לילה לפני מבחן',
  'לא לתזמן משמרת לילה ב-12 השעות שלפני מבחן',
  true, 12, 'blocking'
);

INSERT INTO smart_constraints (user_id, constraint_type, title, description, is_active, value, severity)
VALUES (
  v_user_id,
  'min_study_before_exam',
  'שעות לימוד מינימליות לפני מבחן',
  'לזמן לפחות 6 שעות לימוד בשבוע שלפני כל מבחן',
  true, 6, 'warning'
);

INSERT INTO smart_constraints (user_id, constraint_type, title, description, is_active, value, severity)
VALUES (
  v_user_id,
  'max_shifts_per_week',
  'מקסימום משמרות בשבוע',
  'לא יותר מ-3 משמרות בשבוע בתקופת מבחנים',
  true, 3, 'warning'
);


-- ============================
-- INSIGHTS (נוצרות ע"י ה-System)
-- ============================
INSERT INTO insights (user_id, insight_type, title, content, relevance_score, is_read, is_dismissed)
VALUES (
  v_user_id,
  'conflict',
  '⚠️ התנגשות: משמרת לילה לפני מבחן!',
  'זיהינו משמרת לילה ב-' || to_char(CURRENT_DATE + 13, 'DD/MM') || ' שמסתיימת ב-6:00 בבוקר — שעות ספורות לפני מבחן מערכות מידע שלך. מומלץ לבטל משמרת זו או לבקש להחליפה.',
  10, false, false
);

INSERT INTO insights (user_id, insight_type, title, content, relevance_score, is_read, is_dismissed)
VALUES (
  v_user_id,
  'study_pattern',
  '📈 דפוס לימוד מצוין בשבוע האחרון',
  'למדת 3 פעמים השבוע עם ממוצע יעילות 8/10. כך ממשיכים לקראת המבחן!',
  7, true, false
);

INSERT INTO insights (user_id, insight_type, title, content, relevance_score, is_read, is_dismissed)
VALUES (
  v_user_id,
  'work_balance',
  '💡 הצעה: הגדל שעות לימוד לפני מבחן סטטיסטיקה',
  'בשבוע הקרוב יש לך 3 משמרות ומבחן סטטיסטיקה עוד 21 יום. מומלץ לתזמן לפחות 4 סשני לימוד נוספים.',
  8, false, false
);


-- ============================
-- NOTIFICATIONS
-- ============================
INSERT INTO notifications (user_id, notification_type, title, message, related_entity_type, related_entity_id, is_read, priority, scheduled_for)
VALUES (
  v_user_id,
  'conflict',
  '⚠️ התנגשות זוהתה!',
  'משמרת הלילה שלך ב-' || to_char(CURRENT_DATE + 13, 'DD/MM') || ' מתנגשת עם מבחן מערכות מידע. לחץ לפרטים.',
  'shift', v_shift1,
  false, 'high',
  now()
);

INSERT INTO notifications (user_id, notification_type, title, message, is_read, priority, scheduled_for)
VALUES (
  v_user_id,
  'reminder',
  '📚 תזכורת: מבחן מערכות מידע בעוד שבועיים',
  'מבחן מערכות מידע מתקרב! עדיין לא תזמנת מספיק שעות לימוד. פתח את הלוח כדי לתזמן.',
  false, 'medium',
  now() + INTERVAL '1 day'
);

END $$;


-- ============================================================
-- סיום — נתוני הדוגמה הוכנסו בהצלחה
-- עכשיו אפשר לחבר את הפרונטאנד!
-- ============================================================
