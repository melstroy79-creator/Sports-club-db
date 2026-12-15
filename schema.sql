PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS visits;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS schedule;
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS trainers;
DROP TABLE IF EXISTS members;

CREATE TABLE members (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name        TEXT    NOT NULL,
    email            TEXT    NOT NULL UNIQUE,
    birth_date       DATE    NOT NULL,
    phone            TEXT,
    membership_type  TEXT    NOT NULL CHECK (membership_type IN ('monthly','quarterly','yearly')),
    membership_start DATE    NOT NULL,
    membership_end   DATE    NOT NULL,
    CHECK (membership_end > membership_start),
    CHECK (birth_date <= '2010-01-01')
);

CREATE TABLE trainers (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name      TEXT NOT NULL,
    email          TEXT NOT NULL UNIQUE,
    specialization TEXT NOT NULL,
    phone          TEXT,
    hire_date      DATE NOT NULL,
    salary         REAL NOT NULL CHECK (salary > 0)
);

CREATE TABLE classes (
    id           INTEGER PRIMARY KEY AUTOINCREMENT,
    name         TEXT    NOT NULL,
    trainer_id   INTEGER NOT NULL,
    class_type   TEXT    NOT NULL,
    max_capacity INTEGER NOT NULL CHECK (max_capacity > 0),
    duration_min INTEGER NOT NULL CHECK (duration_min > 0),
    room         TEXT    NOT NULL,
    price        REAL    NOT NULL CHECK (price >= 0),
    FOREIGN KEY (trainer_id) REFERENCES trainers(id)
);

CREATE TABLE schedule (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    class_id    INTEGER NOT NULL,
    day_of_week TEXT    NOT NULL CHECK (day_of_week IN ('Mon','Tue','Wed','Thu','Fri','Sat','Sun')),
    start_time  TEXT    NOT NULL,
    end_time    TEXT    NOT NULL,
    CHECK (end_time > start_time),
    FOREIGN KEY (class_id) REFERENCES classes(id)
);

CREATE TABLE visits (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id  INTEGER NOT NULL,
    class_id   INTEGER NOT NULL,
    visit_date DATE    NOT NULL,
    status     TEXT    NOT NULL DEFAULT 'attended' CHECK (status IN ('attended','missed','cancelled')),
    FOREIGN KEY (member_id) REFERENCES members(id),
    FOREIGN KEY (class_id)  REFERENCES classes(id)
);

CREATE TABLE payments (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id       INTEGER NOT NULL,
    amount          REAL    NOT NULL CHECK (amount > 0),
    payment_date    DATE    NOT NULL,
    membership_type TEXT    NOT NULL CHECK (membership_type IN ('monthly','quarterly','yearly')),
    period_start    DATE    NOT NULL,
    period_end      DATE    NOT NULL,
    CHECK (period_end > period_start),
    FOREIGN KEY (member_id) REFERENCES members(id)
);

CREATE INDEX idx_visits_member_id   ON visits(member_id);
CREATE INDEX idx_visits_class_id    ON visits(class_id);
CREATE INDEX idx_visits_date        ON visits(visit_date);
CREATE INDEX idx_classes_trainer_id ON classes(trainer_id);
CREATE INDEX idx_payments_member_id ON payments(member_id);
CREATE INDEX idx_payments_type      ON payments(membership_type);
CREATE INDEX idx_schedule_class_id  ON schedule(class_id);