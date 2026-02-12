-- ============================================================
-- RCCG Celebration Portal - PostgreSQL Schema
-- For Render.com deployment
-- ============================================================

-- ─── MEMBERS TABLE ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS members (
    id              SERIAL PRIMARY KEY,
    firstname       VARCHAR(100) NOT NULL,
    lastname        VARCHAR(100) NOT NULL,
    phone           VARCHAR(20) NOT NULL,
    email           VARCHAR(150),
    date_of_birth   DATE NOT NULL,
    member_type     VARCHAR(10) NOT NULL DEFAULT 'old' CHECK (member_type IN ('new', 'old')),
    gender          VARCHAR(10) CHECK (gender IN ('male', 'female', 'other')),
    notes           TEXT,
    photo_url       VARCHAR(500),
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_members_dob ON members(date_of_birth);
CREATE INDEX idx_members_phone ON members(phone);
CREATE INDEX idx_members_type ON members(member_type);
CREATE INDEX idx_members_active ON members(is_active);

-- ─── BIRTHDAY PHOTOS TABLE ──────────────────────────────────
-- Stores member photos for birthday banner generation
CREATE TABLE IF NOT EXISTS birthday_photos (
    id                SERIAL PRIMARY KEY,
    member_id         INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    photo_data        TEXT NOT NULL,  -- Base64 encoded image
    photo_mime_type   VARCHAR(50) DEFAULT 'image/jpeg',
    uploaded_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    year              INTEGER NOT NULL,
    requested_at      TIMESTAMP,
    banner_generated  BOOLEAN DEFAULT FALSE,
    banner_sent       BOOLEAN DEFAULT FALSE,
    banner_url        VARCHAR(500),
    UNIQUE(member_id, year)
);

CREATE INDEX idx_birthday_photos_year ON birthday_photos(year);
CREATE INDEX idx_birthday_photos_generated ON birthday_photos(banner_generated);

-- ─── BIRTHDAY LOGS TABLE ────────────────────────────────────
-- Tracks all sent messages
CREATE TABLE IF NOT EXISTS birthday_logs (
    id          SERIAL PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    log_type    VARCHAR(30) NOT NULL CHECK (log_type IN ('birthday_day', 'reminder_day_before', 'photo_request', 'birthday_banner', 'group_notification')),
    message     TEXT,
    status      VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('sent', 'failed', 'pending')),
    wa_msg_id   VARCHAR(100),
    sent_at     TIMESTAMP,
    error_msg   TEXT,
    log_date    DATE NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(member_id, log_date, log_type)
);

CREATE INDEX idx_birthday_logs_date ON birthday_logs(log_date);
CREATE INDEX idx_birthday_logs_status ON birthday_logs(status);

-- ─── SETTINGS TABLE ─────────────────────────────────────────
CREATE TABLE IF NOT EXISTS settings (
    setting_key   VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Default settings
INSERT INTO settings (setting_key, setting_value) VALUES
    ('church_name', 'RCCG Celebration'),
    ('church_whatsapp_group', '+2348000000000'),  -- UPDATE THIS
    ('timezone', 'Africa/Lagos'),
    ('birthday_message',
     '🎂 *Happy Birthday, {firstname}!* 🎉\n\nOn behalf of the entire RCCG family, we celebrate YOU today! 🙌\n\nMay God''s choicest blessings, favour, and divine health be yours in this new year of your life.\n\nYou are deeply loved and appreciated! ❤️\n\n*Many happy returns!*\n\n— With Love, RCCG Family'),
    ('photo_request_message',
     '📸 *Birthday Photo Request*\n\nHello {firstname}! 🎉\n\nYour birthday is TOMORROW and we want to make it extra special!\n\nPlease reply with a recent photo of yourself. We''ll create a beautiful birthday banner just for you! 🎂\n\nSimply take a selfie or choose your favorite photo and send it back.\n\n— RCCG Celebration Team ❤️'),
    ('banner_birthday_message',
     '🎂✨ *HAPPY BIRTHDAY {firstname}!* ✨🎂\n\nOn behalf of the entire RCCG family, we celebrate YOU today!\n\nMay this new year overflow with God''s grace, divine health, and abundant blessings!\n\nYou are deeply loved! ❤️\n\n— RCCG Family 🎉'),
    ('group_notification_message',
     '🎉 *BIRTHDAY CELEBRATION ALERT* 🎉\n\nToday we celebrate *{firstname} {lastname}*!\n\nPlease join us in wishing them a blessed birthday! 🎂\n\nMay God''s favour surround them always! 🙏\n\n— RCCG Celebration Team'),
    ('banner_enabled', '1'),
    ('banner_width', '1080'),
    ('banner_height', '1080'),
    ('notifications_enabled', '1')
ON CONFLICT (setting_key) DO NOTHING;

-- ─── AUTO-UPDATE TIMESTAMP TRIGGER ─────────────────────────
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_members_updated_at BEFORE UPDATE ON members
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_settings_updated_at BEFORE UPDATE ON settings
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
