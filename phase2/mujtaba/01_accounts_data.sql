-- Fictional data for the December checkout examples.

INSERT INTO Account (
    account_id, username, email, account_status, created_at
) VALUES
    (101, 'salim.bashir', 'salim.bashir@example.com', 'active', '2026-12-01 08:00:00'),
    (102, 'taha.zafar', 'taha.zafar@example.com', 'active', '2026-12-01 08:00:00'),
    (103, 'hadi.abbas', 'hadi.abbas@example.com', 'active', '2026-12-01 08:00:00'),
    (104, 'asad.latif', 'asad.latif@example.com', 'active', '2026-12-01 08:00:00'),
    (105, 'raza.babar', 'raza.babar@example.com', 'active', '2026-12-01 08:00:00'),
    (106, 'iram.javed', 'iram.javed@example.com', 'active', '2026-12-01 08:00:00'),
    (107, 'hasan.rafi', 'hasan.rafi@example.com', 'active', '2026-12-01 08:00:00'),
    (108, 'amal.saleem', 'amal.saleem@example.com', 'active', '2026-12-01 08:00:00'),
    (109, 'adeel.amin', 'adeel.amin@example.com', 'active', '2026-12-01 08:00:00'),
    (110, 'sadia.mir', 'sadia.mir@example.com', 'active', '2026-12-01 08:00:00'),
    (111, 'haroon.shah', 'haroon.shah@example.com', 'active', '2026-12-01 08:00:00'),
    (112, 'jawad.nazir', 'jawad.nazir@example.com', 'active', '2026-12-01 08:00:00'),
    (113, 'alia.tariq', 'alia.tariq@example.com', 'active', '2026-12-01 08:00:00'),
    (114, 'osman.ahmed', 'osman.ahmed@example.com', 'active', '2026-12-01 08:00:00'),
    (115, 'samina.arif', 'samina.arif@example.com', 'active', '2026-12-01 08:00:00'),
    (1, 'hiba.saeed', 'hiba.saeed@example.com', 'active', '2026-12-03 08:00:00'),
    (2, 'arif.noor', 'arif.noor@example.com', 'active', '2026-12-04 08:00:00'),
    (3, 'zoya.asif', 'zoya.asif@example.com', 'active', '2026-12-05 08:00:00'),
    (4, 'moiz.khan', 'moiz.khan@example.com', 'active', '2026-12-02 08:00:00'),
    (5, 'rida.umar', 'rida.umar@example.com', 'active', '2026-12-03 08:00:00'),
    (6, 'faris.shah', 'faris.shah@example.com', 'active', '2026-12-04 08:00:00'),
    (7, 'mina.sultan', 'mina.sultan@example.com', 'active', '2026-12-05 08:00:00'),
    (8, 'daniyal.aziz', 'daniyal.aziz@example.com', 'active', '2026-12-02 08:00:00'),
    (9, 'sana.raza', 'sana.raza@example.com', 'active', '2026-12-03 08:00:00'),
    (10, 'anas.malik', 'anas.malik@example.com', 'active', '2026-12-04 08:00:00'),
    (11, 'hira.akram', 'hira.akram@example.com', 'active', '2026-12-05 08:00:00'),
    (12, 'saad.akbar', 'saad.akbar@example.com', 'active', '2026-12-02 08:00:00');

INSERT INTO CustomerProfile (
    customer_id, account_id, full_name, mobile, profile_image, email_verified
) VALUES
    (1, 1, 'Hiba Saeed', '0300-0000001', NULL, 1),
    (2, 2, 'Arif Noor', '0300-0000002', NULL, 1),
    (3, 3, 'Zoya Asif', '0300-0000003', NULL, 1),
    (4, 4, 'Moiz Khan', '0300-0000004', NULL, 1),
    (5, 5, 'Rida Umar', '0300-0000005', NULL, 1),
    (6, 6, 'Faris Shah', '0300-0000006', NULL, 1),
    (7, 7, 'Mina Sultan', '0300-0000007', NULL, 1),
    (8, 8, 'Daniyal Aziz', '0300-0000008', NULL, 1),
    (9, 9, 'Sana Raza', '0300-0000009', NULL, 1),
    (10, 10, 'Anas Malik', '0300-0000010', NULL, 1),
    (11, 11, 'Hira Akram', '0300-0000011', NULL, 1),
    (12, 12, 'Saad Akbar', '0300-0000012', NULL, 1);

INSERT INTO StaffProfile (
    staff_id, account_id, full_name, staff_role, employment_status, joined_at
) VALUES
    (1, 101, 'Salim Bashir', 'driver', 'active', '2026-12-01 09:00:00'),
    (2, 102, 'Taha Zafar', 'driver', 'active', '2026-12-01 09:00:00'),
    (3, 103, 'Hadi Abbas', 'driver', 'active', '2026-12-01 09:00:00'),
    (4, 104, 'Asad Latif', 'driver', 'active', '2026-12-01 09:00:00'),
    (5, 105, 'Raza Babar', 'driver', 'active', '2026-12-01 09:00:00'),
    (6, 106, 'Iram Javed', 'driver', 'active', '2026-12-01 09:00:00'),
    (7, 107, 'Hasan Rafi', 'driver', 'active', '2026-12-01 09:00:00'),
    (8, 108, 'Amal Saleem', 'driver', 'active', '2026-12-01 09:00:00'),
    (9, 109, 'Adeel Amin', 'driver', 'active', '2026-12-01 09:00:00'),
    (10, 110, 'Sadia Mir', 'driver', 'active', '2026-12-01 09:00:00'),
    (11, 111, 'Haroon Shah', 'driver', 'active', '2026-12-01 09:00:00'),
    (12, 112, 'Jawad Nazir', 'driver', 'active', '2026-12-01 09:00:00'),
    (13, 113, 'Alia Tariq', 'admin', 'active', '2026-12-01 09:00:00'),
    (14, 114, 'Osman Ahmed', 'warehouse', 'active', '2026-12-01 09:00:00'),
    (15, 115, 'Samina Arif', 'finance', 'active', '2026-12-01 09:00:00');

INSERT INTO ShoppingSession (
    session_id, account_id, session_token, status, created_at, expires_at
) VALUES
    (1, 1, 'bb130a4224863b7e2f1179938b3fb11bbc8fb255c99151305ffbdd35df04e4fe', 'closed', '2026-12-03 08:00:00', '2026-12-09 22:00:00'),
    (2, 2, '4ee1a630008c66ca354ddc3e207bf58a90634450d43e32eea035032e98dfc92f', 'closed', '2026-12-04 08:00:00', '2026-12-09 22:00:00'),
    (3, 3, '227936a4c1eada2ab6c4e83d85aeab12879811edaa8e8afa70a62da9fbaa5f38', 'closed', '2026-12-05 08:00:00', '2026-12-09 22:00:00'),
    (4, 4, '508ec2c37360883c997919a4342d7bc56bb9c7dd959c4a1ef3bdd1a3379f2e6b', 'closed', '2026-12-02 08:00:00', '2026-12-09 22:00:00'),
    (5, 5, '9fda66a24130059b54c64136e7bb7d79b65e1a700a0f1c1ea63e32c70ba27777', 'closed', '2026-12-03 08:00:00', '2026-12-09 22:00:00'),
    (6, 6, '2cf7f48a73ac7234cd9752a993a399fa051b0b2ea6d2b1cf2f1afc6370c478c5', 'closed', '2026-12-04 08:00:00', '2026-12-09 22:00:00'),
    (7, 7, 'f940127b200f156a15eab141a4e90aa57480738851b3d4dd447eaab85199a5fb', 'closed', '2026-12-05 08:00:00', '2026-12-09 22:00:00'),
    (8, 8, '6a6dd5c39369c6c7ca467d8a307dff6c92b43382ad876b5646d46d050380d6bd', 'closed', '2026-12-02 08:00:00', '2026-12-09 22:00:00'),
    (9, 9, '169a58d05e002989e71d15ef287ebff25e4cb68b4b623a9ddcaf871cf1fb8db6', 'closed', '2026-12-03 08:00:00', '2026-12-09 22:00:00'),
    (10, 10, 'c25e6a70c2db06ee956963103edd4a8476416e4bfe38de72d610a13da2cd682c', 'closed', '2026-12-04 08:00:00', '2026-12-09 22:00:00'),
    (11, 11, '4324cf7ede5eadf5fe6781c8eb739508707184fa75beb6b7b9070d46cfe5ad8e', 'closed', '2026-12-05 08:00:00', '2026-12-09 22:00:00'),
    (12, 12, '8aadf90ca987e6d7f3ce69545f448d493be6751cb81ebbbbdc3ecfe193b1a717', 'closed', '2026-12-02 08:00:00', '2026-12-09 22:00:00'),
    (13, NULL, '84983c60f7daadc1cb8698621f802c0d9f9a3c3c295c810748fb048115c186ec', 'expired', '2026-12-08 09:00:00', '2026-12-08 12:00:00');

INSERT INTO EmailVerification (
    verification_id, session_id, email, code_digest, status, expires_at, verified_at
) VALUES
    (1, 1, 'hiba.saeed@example.com', '0ae32cc37d5bace02109ce8618f0dac97e49f26a11663e086096d92befb92bb8', 'verified', '2026-12-03 08:15:00', '2026-12-03 08:03:00'),
    (2, 2, 'arif.noor@example.com', '2408574b30056bcc2f7101f2fac2fc96f4206fd563cf915ddbbe3bc13260a81c', 'verified', '2026-12-04 08:15:00', '2026-12-04 08:03:00'),
    (3, 3, 'zoya.asif@example.com', 'e964fe6b0a9891dfba2a3bf0bd331cfecbad5214291001ecfb3acc54b78c7697', 'verified', '2026-12-05 08:15:00', '2026-12-05 08:03:00'),
    (4, 4, 'moiz.khan@example.com', '128c6baf17d86830b16be753e821c7f8b35d9c2577e033fbb7c62bea920adad6', 'verified', '2026-12-02 08:15:00', '2026-12-02 08:03:00'),
    (5, 5, 'rida.umar@example.com', 'a312f4d1349ab211eac142e4ad74bb33197eb2050462219cef26c1e2862704f6', 'verified', '2026-12-03 08:15:00', '2026-12-03 08:03:00'),
    (6, 6, 'faris.shah@example.com', 'eddb5c464f4906b8e8419389b7c25eb792dc6acba28e7692e184ebae70acd06b', 'verified', '2026-12-04 08:15:00', '2026-12-04 08:03:00'),
    (7, 7, 'mina.sultan@example.com', '88bf882a416de23c78cb6019e4c9223d4e66bfa4dac54880831b8bb24079d80c', 'verified', '2026-12-05 08:15:00', '2026-12-05 08:03:00'),
    (8, 8, 'daniyal.aziz@example.com', '90b648b4f61782d6b7e28de68581bbc9406d322f65ab6cf60c869d4d712de792', 'verified', '2026-12-02 08:15:00', '2026-12-02 08:03:00'),
    (9, 9, 'sana.raza@example.com', '7cdd011d1f0281795ddf21b20a2a068fa29af068d0894e6b3ee97506cc83cfc1', 'verified', '2026-12-03 08:15:00', '2026-12-03 08:03:00'),
    (10, 10, 'anas.malik@example.com', '5ece14ebb7cf9d186091ffc2190111e9fdb572744a130363ffaabeea02062859', 'verified', '2026-12-04 08:15:00', '2026-12-04 08:03:00'),
    (11, 11, 'hira.akram@example.com', 'aecb5f51c90724a8f8715402361529d02a0730ca97841cdb8b3037c151131484', 'verified', '2026-12-05 08:15:00', '2026-12-05 08:03:00'),
    (12, 12, 'saad.akbar@example.com', '7edecd47836fe67053e4dc461d9598e6900777e25ed2939c1561435e488971e0', 'verified', '2026-12-02 08:15:00', '2026-12-02 08:03:00');

INSERT INTO ShoppingCart (
    cart_id, session_id, status, created_at, updated_at
) VALUES
    (1, 1, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (2, 2, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (3, 3, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (4, 4, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (5, 5, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (6, 6, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (7, 7, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (8, 8, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (9, 9, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (10, 10, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (11, 11, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (12, 12, 'converted', '2026-12-08 09:00:00', '2026-12-08 10:05:00'),
    (13, 13, 'abandoned', '2026-12-08 09:00:00', '2026-12-08 10:00:00');

INSERT INTO Wishlist (
    wishlist_id, session_id, created_at
) VALUES
    (1, 1, '2026-12-03 09:00:00'),
    (2, 2, '2026-12-04 09:00:00'),
    (3, 3, '2026-12-05 09:00:00'),
    (4, 4, '2026-12-02 09:00:00'),
    (5, 5, '2026-12-03 09:00:00'),
    (6, 6, '2026-12-04 09:00:00'),
    (7, 7, '2026-12-05 09:00:00'),
    (8, 8, '2026-12-02 09:00:00'),
    (9, 9, '2026-12-03 09:00:00'),
    (10, 10, '2026-12-04 09:00:00'),
    (11, 11, '2026-12-05 09:00:00'),
    (12, 12, '2026-12-02 09:00:00');

INSERT INTO Category (
    category_id, name, description
) VALUES
    (1, 'Tea', 'Store section for tea'),
    (2, 'Rice', 'Store section for rice'),
    (3, 'Clothing', 'Store section for clothing'),
    (4, 'Kitchen', 'Store section for kitchen'),
    (5, 'Biscuits', 'Store section for biscuits'),
    (6, 'Laundry', 'Store section for laundry'),
    (7, 'Personal care', 'Store section for personal care'),
    (8, 'Linen', 'Store section for linen'),
    (9, 'Stationery', 'Store section for stationery'),
    (10, 'Home storage', 'Store section for home storage'),
    (11, 'Cooking oil', 'Store section for cooking oil'),
    (12, 'Pulses', 'Store section for pulses');
