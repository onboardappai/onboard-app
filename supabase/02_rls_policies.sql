-- ============================================================
-- ON BOARD — פוליסות Row Level Security (RLS)
-- הרץ קובץ זה שני, אחרי 01_create_tables.sql
-- כל משתמש רואה ויכול לשנות רק את הנתונים שלו
-- ============================================================


-- ============================
-- הפעלת RLS על כל הטבלאות
-- ============================
ALTER TABLE profiles          ENABLE ROW LEVEL SECURITY;
ALTER TABLE courses           ENABLE ROW LEVEL SECURITY;
ALTER TABLE exams             ENABLE ROW LEVEL SECURITY;
ALTER TABLE workplaces        ENABLE ROW LEVEL SECURITY;
ALTER TABLE shifts            ENABLE ROW LEVEL SECURITY;
ALTER TABLE study_sessions    ENABLE ROW LEVEL SECURITY;
ALTER TABLE assignments       ENABLE ROW LEVEL SECURITY;
ALTER TABLE syllabuses        ENABLE ROW LEVEL SECURITY;
ALTER TABLE smart_constraints ENABLE ROW LEVEL SECURITY;
ALTER TABLE insights          ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications     ENABLE ROW LEVEL SECURITY;


-- ============================
-- PROFILES
-- ============================
CREATE POLICY "profiles_select" ON profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "profiles_insert" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

CREATE POLICY "profiles_update" ON profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "profiles_delete" ON profiles
  FOR DELETE USING (auth.uid() = id);


-- ============================
-- COURSES
-- ============================
CREATE POLICY "courses_select" ON courses
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "courses_insert" ON courses
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "courses_update" ON courses
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "courses_delete" ON courses
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- EXAMS
-- ============================
CREATE POLICY "exams_select" ON exams
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "exams_insert" ON exams
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "exams_update" ON exams
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "exams_delete" ON exams
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- WORKPLACES
-- ============================
CREATE POLICY "workplaces_select" ON workplaces
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "workplaces_insert" ON workplaces
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "workplaces_update" ON workplaces
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "workplaces_delete" ON workplaces
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- SHIFTS
-- ============================
CREATE POLICY "shifts_select" ON shifts
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "shifts_insert" ON shifts
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "shifts_update" ON shifts
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "shifts_delete" ON shifts
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- STUDY_SESSIONS
-- ============================
CREATE POLICY "study_sessions_select" ON study_sessions
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "study_sessions_insert" ON study_sessions
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "study_sessions_update" ON study_sessions
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "study_sessions_delete" ON study_sessions
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- ASSIGNMENTS
-- ============================
CREATE POLICY "assignments_select" ON assignments
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "assignments_insert" ON assignments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "assignments_update" ON assignments
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "assignments_delete" ON assignments
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- SYLLABUSES
-- ============================
CREATE POLICY "syllabuses_select" ON syllabuses
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "syllabuses_insert" ON syllabuses
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "syllabuses_update" ON syllabuses
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "syllabuses_delete" ON syllabuses
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- SMART_CONSTRAINTS
-- ============================
CREATE POLICY "smart_constraints_select" ON smart_constraints
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "smart_constraints_insert" ON smart_constraints
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "smart_constraints_update" ON smart_constraints
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "smart_constraints_delete" ON smart_constraints
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- INSIGHTS
-- נוצרות רק ע"י ה-System (AI) — משתמש רגיל יכול לקרוא ולמחוק בלבד
-- ============================
CREATE POLICY "insights_select" ON insights
  FOR SELECT USING (auth.uid() = user_id);

-- אין INSERT למשתמש רגיל — רק Service Role (ה-AI) יכול להכניס
-- CREATE POLICY "insights_insert" ON insights
--   FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "insights_update" ON insights
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "insights_delete" ON insights
  FOR DELETE USING (auth.uid() = user_id);


-- ============================
-- NOTIFICATIONS
-- נוצרות רק ע"י ה-System — משתמש רגיל יכול לקרוא ולסמן כנקראה
-- ============================
CREATE POLICY "notifications_select" ON notifications
  FOR SELECT USING (auth.uid() = user_id);

-- אין INSERT למשתמש רגיל — רק Service Role יכול להכניס
-- CREATE POLICY "notifications_insert" ON notifications
--   FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "notifications_update" ON notifications
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "notifications_delete" ON notifications
  FOR DELETE USING (auth.uid() = user_id);


-- ============================================================
-- סיום — כל פוליסות ה-RLS הוגדרו
-- המשך לקובץ 03_seed_data.sql
-- ============================================================
