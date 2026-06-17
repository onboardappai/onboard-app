-- ============================================================
-- ON BOARD — יצירת טבלאות
-- הרץ קובץ זה ראשון ב-SQL Editor של Supabase
-- ============================================================


-- ============================
-- FUNCTION: עדכון updated_at אוטומטי
-- ============================
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- ============================
-- FUNCTION: יצירת פרופיל אוטומטית עם הרשמה
-- ============================
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO profiles (id, full_name)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'full_name', '')
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;


-- ============================
-- 1. PROFILES (פרופיל משתמש)
-- ============================
CREATE TABLE IF NOT EXISTS profiles (
  id                    UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  full_name             TEXT,
  profile_picture_url   TEXT,
  academic_institution  TEXT,
  role_at_work          TEXT,
  is_premium            BOOLEAN DEFAULT false,
  created_at            TIMESTAMPTZ DEFAULT now(),
  updated_at            TIMESTAMPTZ DEFAULT now()
);

CREATE TRIGGER update_profiles_updated_at
  BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();

-- יצירת פרופיל אוטומטית כשמשתמש נרשם
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION handle_new_user();


-- ============================
-- 2. COURSES (קורסים)
-- ============================
CREATE TABLE IF NOT EXISTS courses (
  id               UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id          UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  name             TEXT NOT NULL,
  semester         TEXT,
  credits          INTEGER,
  color_tag        TEXT DEFAULT '#2D5AFE',
  difficulty_level INTEGER CHECK (difficulty_level BETWEEN 1 AND 5),
  lecturer_name    TEXT,
  is_active        BOOLEAN DEFAULT true,
  created_at       TIMESTAMPTZ DEFAULT now(),
  updated_at       TIMESTAMPTZ DEFAULT now()
);

CREATE TRIGGER update_courses_updated_at
  BEFORE UPDATE ON courses
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();


-- ============================
-- 3. EXAMS (מבחנים)
-- ============================
CREATE TABLE IF NOT EXISTS exams (
  id               UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id          UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  course_id        UUID REFERENCES courses(id) ON DELETE CASCADE NOT NULL,
  title            TEXT NOT NULL,
  exam_date        DATE NOT NULL,
  start_time       TIME,
  duration_minutes INTEGER,
  location         TEXT,
  weight_in_grade  NUMERIC(5,2),
  exam_type        TEXT DEFAULT 'final',
  is_completed     BOOLEAN DEFAULT false,
  grade            NUMERIC(5,2),
  created_at       TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 4. WORKPLACES (מקומות עבודה)
-- חייב להיות לפני SHIFTS כי SHIFTS מפנה אליו
-- ============================
CREATE TABLE IF NOT EXISTS workplaces (
  id                     UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id                UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  name                   TEXT NOT NULL,
  base_hourly_rate       NUMERIC(10,2),
  night_shift_multiplier NUMERIC(4,2) DEFAULT 1.5,
  address                TEXT,
  is_active              BOOLEAN DEFAULT true,
  created_at             TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 5. SHIFTS (משמרות)
-- ============================
CREATE TABLE IF NOT EXISTS shifts (
  id                 UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id            UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  workplace_id       UUID REFERENCES workplaces(id) ON DELETE SET NULL,
  shift_type         TEXT,
  start_datetime     TIMESTAMPTZ NOT NULL,
  end_datetime       TIMESTAMPTZ NOT NULL,
  role               TEXT,
  hourly_rate        NUMERIC(10,2),
  status             TEXT DEFAULT 'approved',
  is_conflict_flagged BOOLEAN DEFAULT false,
  notes              TEXT,
  created_at         TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 6. STUDY_SESSIONS (סשני לימוד)
-- ============================
CREATE TABLE IF NOT EXISTS study_sessions (
  id                 UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id            UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  course_id          UUID REFERENCES courses(id) ON DELETE CASCADE,
  start_datetime     TIMESTAMPTZ NOT NULL,
  end_datetime       TIMESTAMPTZ NOT NULL,
  ai_recommended     BOOLEAN DEFAULT false,
  topic              TEXT,
  is_completed       BOOLEAN DEFAULT false,
  effectiveness_score INTEGER CHECK (effectiveness_score BETWEEN 1 AND 10),
  fatigue_level      INTEGER CHECK (fatigue_level BETWEEN 1 AND 10),
  created_at         TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 7. ASSIGNMENTS (מטלות)
-- ============================
CREATE TABLE IF NOT EXISTS assignments (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id         UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  course_id       UUID REFERENCES courses(id) ON DELETE CASCADE,
  title           TEXT NOT NULL,
  description     TEXT,
  due_date        TIMESTAMPTZ,
  weight_in_grade NUMERIC(5,2),
  estimated_hours NUMERIC(5,2),
  is_completed    BOOLEAN DEFAULT false,
  priority        TEXT DEFAULT 'medium',
  created_at      TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 8. SYLLABUSES (סילבוסים)
-- ============================
CREATE TABLE IF NOT EXISTS syllabuses (
  id             UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  course_id      UUID REFERENCES courses(id) ON DELETE CASCADE NOT NULL,
  user_id        UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  file_url       TEXT,
  file_name      TEXT,
  extracted_text TEXT,
  upload_date    TIMESTAMPTZ DEFAULT now(),
  ai_processed   BOOLEAN DEFAULT false,
  file_size_kb   INTEGER
);


-- ============================
-- 9. SMART_CONSTRAINTS (אילוצים חכמים)
-- הערה: נקרא smart_constraints כי "constraints" הוא מילה שמורה ב-SQL
-- ============================
CREATE TABLE IF NOT EXISTS smart_constraints (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id         UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  constraint_type TEXT NOT NULL,
  title           TEXT NOT NULL,
  description     TEXT,
  is_active       BOOLEAN DEFAULT true,
  value           NUMERIC,
  severity        TEXT DEFAULT 'warning',
  created_at      TIMESTAMPTZ DEFAULT now(),
  updated_at      TIMESTAMPTZ DEFAULT now()
);

CREATE TRIGGER update_smart_constraints_updated_at
  BEFORE UPDATE ON smart_constraints
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();


-- ============================
-- 10. INSIGHTS (תובנות AI)
-- ============================
CREATE TABLE IF NOT EXISTS insights (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id         UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  insight_type    TEXT,
  title           TEXT NOT NULL,
  content         TEXT,
  relevance_score INTEGER CHECK (relevance_score BETWEEN 1 AND 10),
  is_read         BOOLEAN DEFAULT false,
  is_dismissed    BOOLEAN DEFAULT false,
  created_at      TIMESTAMPTZ DEFAULT now()
);


-- ============================
-- 11. NOTIFICATIONS (התראות)
-- ============================
CREATE TABLE IF NOT EXISTS notifications (
  id                  UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id             UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  notification_type   TEXT,
  title               TEXT NOT NULL,
  message             TEXT,
  related_entity_type TEXT,
  related_entity_id   UUID,
  is_read             BOOLEAN DEFAULT false,
  priority            TEXT DEFAULT 'medium',
  scheduled_for       TIMESTAMPTZ,
  created_at          TIMESTAMPTZ DEFAULT now()
);


-- ============================================================
-- סיום — כל 11 הטבלאות נוצרו בהצלחה
-- המשך לקובץ 02_rls_policies.sql
-- ============================================================
