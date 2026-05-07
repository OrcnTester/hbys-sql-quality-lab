INSERT INTO patients VALUES
(1, '11111111111', 'Ahmet Demir', '1985-04-12', '05551112233', '2026-05-01'),
(2, NULL, 'Ayşe Kaya', '1992-09-20', '05554445566', '2026-05-01'),
(3, '33333333333', 'Mehmet Yılmaz', NULL, NULL, '2026-05-02'),
(4, '44444444444', 'Fatma Çelik', '1978-01-10', '05557778899', '2026-05-02'),
(5, '11111111111', 'Ahmet Demir Duplicate', '1985-04-12', '05551112233', '2026-05-03');

INSERT INTO departments VALUES
(1, 'Dahiliye'),
(2, 'Kardiyoloji'),
(3, 'Ortopedi'),
(4, 'Acil Servis');

INSERT INTO doctors VALUES
(1, 'Dr. Selin Arslan', 1),
(2, 'Dr. Murat Koç', 2),
(3, 'Dr. Ece Aydın', 3);

INSERT INTO visits VALUES
(1, 1, 1, 1, '2026-05-01 09:00', 'J20', 'Closed', '2026-05-01 09:45'),
(2, 2, 2, NULL, '2026-05-01 10:00', NULL, 'Open', NULL),
(3, 3, 4, 2, '2026-05-02 11:30', NULL, 'Open', NULL),
(4, 4, 3, 3, '2026-05-02 14:00', 'M54', 'Closed', '2026-05-02 14:50'),
(5, 5, 1, 1, '2026-05-03 08:30', 'R05', 'Closed', '2026-05-03 09:10');

INSERT INTO procedures VALUES
(1, 1, 'SUT001', 'Muayene', 450, 0),
(2, 1, 'SUT010', 'Kan Tahlili', 300, 0),
(3, 3, 'SUT020', 'Acil Müdahale', 900, 0),
(4, 4, 'SUT030', 'Röntgen', 700, 0),
(5, 5, 'SUT001', 'Muayene', 450, 0);

INSERT INTO lab_orders VALUES
(1, 1, 'Hemogram', 'Completed', 0, 1, 'Doktor onayladı'),
(2, 2, 'Troponin', 'Completed', 1, 0, NULL),
(3, 3, 'CRP', 'Waiting', 0, 0, NULL),
(4, 4, 'Biyokimya', 'Completed', 0, 0, NULL);

INSERT INTO prescriptions VALUES
(1, 1, 'Paracetamol', 'Signed', '2026-05-01 09:30'),
(2, 3, 'Antibiyotik', 'Failed', '2026-05-02 12:00'),
(3, 5, 'Öksürük Şurubu', 'Unsigned', '2026-05-03 09:00');

INSERT INTO invoices VALUES
(1, 1, '2026-05-01', 'Created'),
(2, 4, '2026-05-02', 'Created'),
(3, 5, '2026-05-03', 'Created');

INSERT INTO invoice_items VALUES
(1, 1, 1, 'SUT001', 450),
(2, 1, 2, 'SUT010', 300),
(3, 2, 4, 'SUT030', 700),
(4, 3, 5, 'SUT001', 450),
(5, 3, 5, 'SUT001', 450);

INSERT INTO user_actions VALUES
(1, 'vezne01', 'Fatura', 'CREATE_INVOICE', '2026-05-01 10:00', 'Fatura oluşturuldu'),
(2, 'doktor01', 'Poliklinik', 'ENTER_DIAGNOSIS', '2026-05-01 09:20', 'Tanı girildi'),
(3, 'lab01', 'Laboratuvar', 'COMPLETE_RESULT', '2026-05-01 11:15', 'Tetkik sonucu tamamlandı'),
(4, 'doktor02', 'E-Reçete', 'SIGN_FAILED', '2026-05-02 12:01', 'E-imza başarısız');