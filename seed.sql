PRAGMA foreign_keys = ON;

INSERT INTO members (full_name, email, birth_date, phone, membership_type, membership_start, membership_end) VALUES
('Иван Петров',      'ivan.petrov@mail.ru',      '1990-05-15', '+7 900 111-22-33', 'monthly',   DATE('now','-15 days'), DATE('now','+15 days')),
('Мария Сидорова',   'maria.sidorova@mail.ru',   '1995-03-22', '+7 900 222-33-44', 'yearly',    DATE('now','-100 days'), DATE('now','+265 days')),
('Алексей Иванов',   'alexey.ivanov@mail.ru',    '1988-07-10', '+7 900 333-44-55', 'quarterly', DATE('now','-30 days'), DATE('now','+60 days')),
('Елена Смирнова',   'elena.smirnova@mail.ru',   '1992-11-30', '+7 900 444-55-66', 'monthly',   DATE('now','-40 days'), DATE('now','-10 days')),
('Дмитрий Кузнецов', 'dmitry.kuznetsov@mail.ru', '1985-02-14', '+7 900 555-66-77', 'yearly',    DATE('now','-60 days'), DATE('now','+305 days')),
('Ольга Попова',     'olga.popova@mail.ru',      '2000-09-05', '+7 900 666-77-88', 'monthly',   DATE('now','-5 days'),  DATE('now','+25 days')),
('Сергей Васильев',  'sergey.vasiliev@mail.ru',  '1998-04-18', '+7 900 777-88-99', 'quarterly', DATE('now','-90 days'), DATE('now','+1 days')),
('Анна Морозова',    'anna.morozova@mail.ru',    '2001-06-25', '+7 900 888-99-00', 'monthly',   DATE('now','-20 days'), DATE('now','+10 days'));

INSERT INTO trainers (full_name, email, specialization, phone, hire_date, salary) VALUES
('Андрей Волков',    'andrey.volkov@club.ru',    'Силовые тренировки',     '+7 901 100-10-10', '2020-01-15', 80000),
('Наталья Козлова',  'natalya.kozlova@club.ru',  'Йога и пилатес',         '+7 901 200-20-20', '2021-06-01', 75000),
('Михаил Новиков',   'mikhail.novikov@club.ru',  'Кроссфит',               '+7 901 300-30-30', '2019-03-10', 90000),
('Татьяна Федорова', 'tatiana.fedorova@club.ru', 'Бассейн и аквааэробика', '+7 901 400-40-40', '2022-09-05', 70000);

INSERT INTO classes (name, trainer_id, class_type, max_capacity, duration_min, room, price) VALUES
('Силовая тренировка',  1, 'Силовая', 12, 60, 'A1',    800),
('Йога для начинающих', 2, 'Йога',    15, 75, 'B2',    700),
('Кроссфит интенсив',   3, 'Кроссфит',10, 45, 'A2',   1000),
('Аквааэробика',        4, 'Бассейн', 20, 50, 'Pool1', 900),
('Пилатес',             2, 'Пилатес', 12, 60, 'B1',    750);

INSERT INTO schedule (class_id, day_of_week, start_time, end_time) VALUES
(1, 'Mon', '18:00', '19:00'),
(1, 'Wed', '18:00', '19:00'),
(2, 'Tue', '10:00', '11:15'),
(3, 'Mon', '19:30', '20:15'),
(4, 'Sat', '09:00', '09:50'),
(5, 'Tue', '10:30', '11:30'),
(4, 'Thu', '09:00', '09:50'),
(3, 'Fri', '18:00', '18:45');

INSERT INTO visits (member_id, class_id, visit_date, status) VALUES
(1, 1, DATE('now','-2 days'),  'attended'),
(1, 1, DATE('now','-4 days'),  'attended'),
(1, 3, DATE('now','-6 days'),  'attended'),
(2, 2, DATE('now','-1 days'),  'attended'),
(2, 2, DATE('now','-8 days'),  'attended'),
(2, 5, DATE('now','-1 days'),  'attended'),
(3, 4, DATE('now','-3 days'),  'attended'),
(3, 1, DATE('now','-5 days'),  'attended'),
(5, 3, DATE('now','-7 days'),  'attended'),
(5, 1, DATE('now','-2 days'),  'attended'),
(5, 3, DATE('now','-2 days'),  'missed'),
(6, 2, DATE('now','-2 days'),  'attended'),
(8, 4, DATE('now','-4 days'),  'attended'),
(7, 1, DATE('now','-45 days'), 'attended'),
(4, 2, DATE('now','-50 days'), 'attended');

INSERT INTO payments (member_id, amount, payment_date, membership_type, period_start, period_end) VALUES
(1,  3000,  DATE('now','-15 days'), 'monthly',   DATE('now','-15 days'), DATE('now','+15 days')),
(2,  30000, DATE('now','-100 days'),'yearly',    DATE('now','-100 days'),DATE('now','+265 days')),
(3,  8000,  DATE('now','-30 days'), 'quarterly', DATE('now','-30 days'), DATE('now','+60 days')),
(4,  3000,  DATE('now','-40 days'), 'monthly',   DATE('now','-40 days'), DATE('now','-10 days')),
(5,  30000, DATE('now','-60 days'), 'yearly',    DATE('now','-60 days'), DATE('now','+305 days')),
(6,  3000,  DATE('now','-5 days'),  'monthly',   DATE('now','-5 days'),  DATE('now','+25 days')),
(7,  8000,  DATE('now','-90 days'), 'quarterly', DATE('now','-90 days'), DATE('now','+1 days')),
(8,  3000,  DATE('now','-20 days'), 'monthly',   DATE('now','-20 days'), DATE('now','+10 days')),
(1,  3000,  DATE('now','-45 days'), 'monthly',   DATE('now','-45 days'), DATE('now','-15 days')),
(6,  3000,  DATE('now','-35 days'), 'monthly',   DATE('now','-35 days'), DATE('now','-5 days'));