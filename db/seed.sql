-- =====================================================================
-- HarbourView Estates - SAMPLE DATA (INSERT statements)
-- Run AFTER the CREATE TABLE script, on a FRESH database.
-- IDs are not given explicitly: SERIAL numbers rows 1, 2, 3... in the
-- order inserted, and the foreign keys below rely on that order.
-- Inserted parents first, children after (same order as the CREATEs).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Branches (3)  -> Branch_ID 1..3
-- ---------------------------------------------------------------------
INSERT INTO Branches (Branch_Name, Branch_Address, Branch_Postcode, Branch_Phone_Num, Branch_Email) VALUES
('HarbourView Southsea',    '45 Palmerston Road, Southsea', 'PO5 3QE',  '023 9282 1100', 'southsea@harbourview.co.uk'),
('HarbourView Southampton', '12 Bedford Place, Southampton', 'SO15 2DB', '023 8063 4400', 'southampton@harbourview.co.uk'),
('HarbourView Brighton',    '88 Western Road, Brighton',    'BN1 2LA',  '01273 220330',  'brighton@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Property_Owners (8)  -> Owner_ID 1..8
-- ---------------------------------------------------------------------
INSERT INTO Property_Owners (Owner_Name, Owner_Surname, Owner_Phone_Num, Owner_Email) VALUES
('Robert',  'Green',  '07700 900101', 'robert.green@example.com'),
('Linda',   'Green',  '07700 900102', 'linda.green@example.com'),
('Michael', 'Shaw',   '07700 900103', 'michael.shaw@example.com'),
('Fatima',  'Khan',   '07700 900104', 'fatima.khan@example.com'),
('David',   'Lewis',  '07700 900105', 'david.lewis@example.com'),
('Helen',   'Ward',   '07700 900106', 'helen.ward@example.com'),
('Oliver',  'Price',  '07700 900107', 'oliver.price@example.com'),
('Grace',   'Turner', '07700 900108', 'grace.turner@example.com');

-- ---------------------------------------------------------------------
-- Clients (10)  -> Client_ID 1..10
-- Clients 2 and 3 are a couple (view together).
-- Client 10 has just registered: no requirements, viewings or offers.
-- ---------------------------------------------------------------------
INSERT INTO Clients (Client_Name, Client_Surname, Client_Email, Client_Phone_Num, Registration_Date) VALUES
('Aisha',     'Rahman',   'aisha.rahman@example.com',   '07700 900201', '2026-08-20'),
('Ben',       'Foster',   'ben.foster@example.com',     '07700 900202', '2026-06-01'),
('Charlotte', 'Foster',   'charlotte.foster@example.com','07700 900203', '2026-06-01'),
('Marcus',    'Lee',      'marcus.lee@example.com',     '07700 900204', '2026-09-02'),
('Sophie',    'Bennett',  'sophie.bennett@example.com', '07700 900205', '2026-09-15'),
('Kwame',     'Mensah',   'kwame.mensah@example.com',   '07700 900206', '2026-07-01'),
('Hannah',    'Morris',   'hannah.morris@example.com',  '07700 900207', '2026-09-01'),
('Lucas',     'Silva',    'lucas.silva@example.com',    '07700 900208', '2026-10-12'),
('Isabel',    'Clarke',   'isabel.clarke@example.com',  '07700 900209', '2026-10-30'),
('Ryan',      'O''Connor','ryan.oconnor@example.com',   '07700 900210', '2026-11-20');

-- ---------------------------------------------------------------------
-- Agents (7)  -> Agent_ID 1..7
-- Branch 1: agents 1-3, Branch 2: agents 4-5, Branch 3: agents 6-7
-- ---------------------------------------------------------------------
INSERT INTO Agents (Branch_ID, Agent_Name, Agent_Surname, Agent_Job_Role, Agent_Phone_Num, Agent_Email) VALUES
(1, 'Sarah',  'Mitchell', 'Branch Manager',          '07700 900301', 'sarah.mitchell@harbourview.co.uk'),
(1, 'James',  'Carter',   'Senior Sales Negotiator', '07700 900302', 'james.carter@harbourview.co.uk'),
(1, 'Priya',  'Patel',    'Lettings Negotiator',     '07700 900303', 'priya.patel@harbourview.co.uk'),
(2, 'Tom',    'Hughes',   'Branch Manager',          '07700 900304', 'tom.hughes@harbourview.co.uk'),
(2, 'Emily',  'Clarke',   'Sales Negotiator',        '07700 900305', 'emily.clarke@harbourview.co.uk'),
(3, 'Daniel', 'Brooks',   'Branch Manager',          '07700 900306', 'daniel.brooks@harbourview.co.uk'),
(3, 'Chloe',  'Evans',    'Lettings Negotiator',     '07700 900307', 'chloe.evans@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Properties (10)  -> Prop_ID 1..10
-- Property_Size in square metres. Price = sale price (Sale) or monthly rent (Let).
-- Props 1 and 3 are the SAME house listed twice (for sale and to let).
-- Props 4 and 6 have accepted offers, so Is_Active = FALSE.
-- Prop 5 has no EPC certificate yet (NULL). Prop 8 is a studio (0 bedrooms).
-- Prop 7 has no offers at all.
-- ---------------------------------------------------------------------
INSERT INTO Properties (Branch_ID, Tenancy_Type, Property_Info, Postcode, Is_Active, Listing_Date, Property_Size, Bedrooms_Count, Property_Type, Address_Line, EPC_Rating, Price) VALUES
(1, 'Sale', 'Victorian terrace close to Southsea seafront',  'PO4 0LB',  TRUE,  '2026-08-15',  95, 3, 'Terraced',      '14 Albert Road, Southsea',            'D', 285000.00),
(1, 'Let',  'Modern furnished flat with balcony',            'PO5 3AB',  TRUE,  '2026-09-01',  62, 2, 'Flat',          'Flat 6, 22 Osborne Road, Southsea',   'C',   1250.00),
(1, 'Let',  'Victorian terrace, also offered to let',        'PO4 0LB',  TRUE,  '2026-10-01',  95, 3, 'Terraced',      '14 Albert Road, Southsea',            'D',   1600.00),
(1, 'Sale', 'Detached family home with garden and garage',   'PO6 3HN',  FALSE, '2026-06-10', 160, 4, 'Detached',      '7 Highbury Grove, Cosham',            'B', 465000.00),
(2, 'Sale', 'Two-bed apartment near the city centre',        'SO14 3AE', TRUE,  '2026-09-20',  70, 2, 'Flat',          'Flat 12, 5 Ocean Way, Southampton',   NULL, 215000.00),
(2, 'Let',  'Shared house with four double rooms',           'SO17 1QA', FALSE, '2026-07-01', 120, 4, 'Terraced',      '31 Portswood Road, Southampton',      'E',   2200.00),
(2, 'Sale', 'Semi-detached house in a quiet cul-de-sac',     'SO16 7BT', TRUE,  '2026-10-15', 105, 3, 'Semi-detached', '9 Lordswood Close, Southampton',      'C', 340000.00),
(3, 'Let',  'Studio flat with sea views',                    'BN1 2FL',  TRUE,  '2026-10-05',  32, 0, 'Studio',        'Flat 3, 41 Regency Square, Brighton', 'C',    950.00),
(3, 'Sale', 'Period townhouse over four floors',             'BN2 1JB',  TRUE,  '2026-09-12', 180, 5, 'Townhouse',     '18 Sussex Square, Brighton',          'D', 875000.00),
(3, 'Let',  'Newly refurbished ground floor flat',           'BN3 3TL',  TRUE,  '2026-11-02',  58, 1, 'Flat',          'Flat 1, 66 Church Road, Hove',        'B',   1100.00);

-- ---------------------------------------------------------------------
-- Property_Ownership (13)
-- Props 1/3: joint owners 50/50. Prop 5: unequal joint owners 60/40.
-- Owner 3 is a landlord (props 2, 6) AND a seller (prop 7).
-- Owner 6 co-owns a sale (prop 5) AND lets prop 10.
-- Every owner owns at least one property, every property has an owner.
-- ---------------------------------------------------------------------
INSERT INTO Property_Ownership (Owner_ID, Prop_ID, Ownership_Pct, Ownership_Start_Date) VALUES
(1, 1,  50.00, '2015-04-01'),
(2, 1,  50.00, '2015-04-01'),
(1, 3,  50.00, '2015-04-01'),
(2, 3,  50.00, '2015-04-01'),
(3, 2, 100.00, '2019-06-20'),
(4, 4, 100.00, '2010-09-01'),
(5, 5,  60.00, '2021-03-15'),
(6, 5,  40.00, '2021-03-15'),
(3, 6, 100.00, '2018-01-10'),
(3, 7, 100.00, '2016-11-05'),
(7, 8, 100.00, '2020-02-28'),
(8, 9, 100.00, '2012-07-19'),
(6, 10, 100.00, '2022-05-30');

-- ---------------------------------------------------------------------
-- Price_Log (6)  -> Log_ID 1..6
-- The last New_Price for each property matches Properties.Price.
-- Props 1 and 9 were reduced twice.
-- ---------------------------------------------------------------------
INSERT INTO Price_Log (Prop_ID, Old_Price, New_Price, Change_Date) VALUES
(1, 310000.00, 295000.00, '2026-09-10'),
(1, 295000.00, 285000.00, '2026-10-20'),
(2,   1300.00,   1250.00, '2026-09-25'),
(5, 225000.00, 215000.00, '2026-10-28'),
(9, 925000.00, 895000.00, '2026-10-01'),
(9, 895000.00, 875000.00, '2026-11-10');

-- ---------------------------------------------------------------------
-- Requirements (8)  -> Requirement_ID 1..8
-- Client 5 is both a buyer and a tenant (two rows).
-- Clients 3, 9 and 10 have no requirements.
-- ---------------------------------------------------------------------
INSERT INTO Requirements (Client_ID, Tenancy_Type, Property_Type, Min_Bedrooms, Max_Price, Preferred_Area, Notes) VALUES
(1, 'Sale', 'Terraced',  3, 300000.00, 'Southsea',    'First-time buyer, mortgage agreed in principle'),
(2, 'Sale', 'Detached',  4, 500000.00, 'Cosham',      'Buying jointly with partner'),
(4, 'Let',  'Flat',      2,   1300.00, 'Southsea',    NULL),
(5, 'Sale', 'Flat',      2, 230000.00, 'Southampton', 'Cash buyer'),
(5, 'Let',  'Flat',      1,   1000.00, 'Southampton', 'Needs a short let until the purchase completes'),
(6, 'Let',  'Terraced',  4,   2400.00, 'Portswood',   'Group of four postgraduate students'),
(7, 'Let',  'Studio',    0,   1000.00, 'Brighton',    NULL),
(8, 'Sale', 'Townhouse', 4, 900000.00, 'Brighton',    'Relocating from London');

-- ---------------------------------------------------------------------
-- Viewings (12)  -> Booking_ID 1..12
-- Each agent belongs to the branch that manages the property.
-- Booking 5 was cancelled. Bookings 10 and 11 are in the future.
-- Prop 7 has a viewing booked but no offers.
-- ---------------------------------------------------------------------
INSERT INTO Viewings (Prop_ID, Viewing_Status, Viewing_Date, Viewing_Time, Agent_ID) VALUES
(1,  'Completed', '2026-09-05', '10:00', 2),
(1,  'Completed', '2026-10-22', '14:30', 2),
(4,  'Completed', '2026-06-20', '11:00', 1),
(2,  'Completed', '2026-09-10', '17:30', 3),
(2,  'Cancelled', '2026-09-12', '12:00', 3),
(5,  'Completed', '2026-10-30', '13:00', 5),
(6,  'Completed', '2026-07-10', '16:00', 4),
(8,  'Completed', '2026-10-15', '11:30', 7),
(9,  'Completed', '2026-11-12', '15:00', 6),
(7,  'Booked',    '2026-12-03', '10:30', 5),
(3,  'Booked',    '2026-12-05', '18:00', 3),
(10, 'Completed', '2026-11-08', '12:30', 7);

-- ---------------------------------------------------------------------
-- Clients_Viewings (14)
-- Booking 3: couple (clients 2 and 3) viewed together.
-- Booking 9: client 9 did not turn up. Future bookings: Attended = FALSE.
-- ---------------------------------------------------------------------
INSERT INTO Clients_Viewings (Client_ID, Booking_ID, Attended, Client_Feedback, Client_Follow_Up) VALUES
(1, 1,  TRUE,  'Liked the layout, worried about the kitchen size', TRUE),
(1, 2,  TRUE,  'Second viewing, ready to make an offer',           FALSE),
(2, 3,  TRUE,  'Perfect size for the family',                      FALSE),
(3, 3,  TRUE,  'Loved the garden',                                 FALSE),
(4, 4,  TRUE,  'Balcony is a big plus',                            TRUE),
(7, 5,  FALSE, NULL,                                               FALSE),
(5, 6,  TRUE,  'Good value, wants to check the service charges',   TRUE),
(6, 7,  TRUE,  'Rooms are a good size for sharing',                FALSE),
(7, 8,  TRUE,  'Great sea views but quite small',                  TRUE),
(8, 9,  TRUE,  'Impressive, needs some modernising',               TRUE),
(9, 9,  FALSE, NULL,                                               FALSE),
(9, 10, FALSE, NULL,                                               FALSE),
(4, 11, FALSE, NULL,                                               FALSE),
(7, 12, TRUE,  'Nice flat but further from work than hoped',       FALSE);

-- ---------------------------------------------------------------------
-- Offers (10)  -> Offer_ID 1..10
-- Offer 3: accepted SALE (Contract_Start = completion, Contract_End NULL).
-- Offer 6: accepted LET (start and end dates).
-- Offer 4: withdrawn. Offer 10: made without a recorded viewing.
-- ---------------------------------------------------------------------
INSERT INTO Offers (Client_ID, Offer_Date, Offer_Amount, Contract_Start, Contract_End, Offer_Status, Prop_ID, Agent_ID) VALUES
(1, '2026-09-08', 270000.00, NULL,         NULL,         'Rejected',  1,  2),
(1, '2026-10-23', 280000.00, NULL,         NULL,         'Pending',   1,  2),
(2, '2026-06-25', 455000.00, '2026-08-28', NULL,         'Accepted',  4,  1),
(4, '2026-09-11',   1200.00, NULL,         NULL,         'Withdrawn', 2,  3),
(5, '2026-10-31', 205000.00, NULL,         NULL,         'Pending',   5,  5),
(6, '2026-07-12',   2200.00, '2026-09-01', '2027-08-31', 'Accepted',  6,  4),
(7, '2026-10-16',    900.00, NULL,         NULL,         'Rejected',  8,  7),
(8, '2026-11-14', 850000.00, NULL,         NULL,         'Pending',   9,  6),
(7, '2026-11-09',   1050.00, NULL,         NULL,         'Pending',   10, 7),
(9, '2026-11-20',   1550.00, NULL,         NULL,         'Pending',   3,  3);

-- ---------------------------------------------------------------------
-- Counter_Offers (6)  -> Counter_Offer_ID 1..6
-- Offers 2 and 8 each have a chain of two counter offers.
-- ---------------------------------------------------------------------
INSERT INTO Counter_Offers (Offer_ID, Counter_Offer_Amount, Counter_Offer_Status, Counter_Offer_Date) VALUES
(2, 284000.00, 'Rejected', '2026-10-25'),
(2, 282000.00, 'Pending',  '2026-10-27'),
(3, 460000.00, 'Rejected', '2026-06-27'),
(5, 212000.00, 'Pending',  '2026-11-02'),
(8, 870000.00, 'Rejected', '2026-11-16'),
(8, 860000.00, 'Pending',  '2026-11-19');


-- =====================================================================
-- HarbourView Estates - ADDITIONAL SAMPLE DATA (INSERT statements)
-- Run AFTER the existing sample data. New IDs continue from the existing rows.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Branches (2 new) -> Branch_ID 4..5
-- ---------------------------------------------------------------------
INSERT INTO Branches (Branch_Name, Branch_Address, Branch_Postcode, Branch_Phone_Num, Branch_Email) VALUES
('HarbourView Chichester',   '21 North Street, Chichester',              'PO19 1LQ', '01243 785100', 'chichester@harbourview.co.uk'),
('HarbourView Bournemouth',  '102 Old Christchurch Road, Bournemouth',   'BH1 1LG',  '01202 556200', 'bournemouth@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Property_Owners (17 new) -> Owner_ID 9..25
-- ---------------------------------------------------------------------
INSERT INTO Property_Owners (Owner_Name, Owner_Surname, Owner_Phone_Num, Owner_Email) VALUES
('Amelia',    'Hart',         '07700 900109', 'amelia.hart@example.com'),
('Thomas',    'Brennan',      '07700 900110', 'thomas.brennan@example.com'),
('Priya',     'Nair',         '07700 900111', 'priya.nair@example.com'),
('Edward',    'Pemberton',    '07700 900112', 'edward.pemberton@example.com'),
('Sofia',     'Marchetti',    '07700 900113', 'sofia.marchetti@example.com'),
('Gareth',    'Owen',         '07700 900114', 'gareth.owen@example.com'),
('Nina',      'Kowalski',     '07700 900115', 'nina.kowalski@example.com'),
('Patrick',   'Doyle',        '07700 900116', 'patrick.doyle@example.com'),
('Yasmin',    'Qureshi',      '07700 900117', 'yasmin.qureshi@example.com'),
('Callum',    'Reid',         '07700 900118', 'callum.reid@example.com'),
('Margaret',  'Ellis',        '07700 900119', 'margaret.ellis@example.com'),
('Ravi',      'Desai',        '07700 900120', 'ravi.desai@example.com'),
('Chloe',     'Bentley',      '07700 900121', 'chloe.bentley@example.com'),
('Mark',      'Dunn',         '07700 900122', 'mark.dunn@example.com'),
('Eleanor',   'Vance',        '07700 900123', 'eleanor.vance@example.com'),
('Joseph',    'Adeyemi',      '07700 900124', 'joseph.adeyemi@example.com'),
('Hazel',     'Fairweather',  '07700 900125', 'hazel.fairweather@example.com');

-- ---------------------------------------------------------------------
-- Clients (30 new) -> Client_ID 11..40
-- Clients 34, 35 and 36 have no requirements, viewings or offers.
-- ---------------------------------------------------------------------
INSERT INTO Clients (Client_Name, Client_Surname, Client_Email, Client_Phone_Num, Registration_Date) VALUES
('Jamal',     'Osei',        'jamal.osei@example.com',          '07700 900211', '2026-03-04'),
('Lauren',    'Hughes',      'lauren.hughes@example.com',       '07700 900212', '2026-03-19'),
('Harpreet',  'Sandhu',      'harpreet.sandhu@example.com',     '07700 900213', '2026-04-08'),
('Connor',    'Walsh',       'connor.walsh@example.com',        '07700 900214', '2026-04-22'),
('Emma',      'Lindqvist',   'emma.lindqvist@example.com',      '07700 900215', '2026-05-03'),
('Tariq',     'Hassan',      'tariq.hassan@example.com',        '07700 900216', '2026-05-18'),
('Rachel',    'Greaves',     'rachel.greaves@example.com',      '07700 900217', '2026-06-01'),
('Oscar',     'Mendes',      'oscar.mendes@example.com',        '07700 900218', '2026-06-12'),
('Jessica',   'Pryor',       'jessica.pryor@example.com',       '07700 900219', '2026-07-07'),
('Kofi',      'Boateng',     'kofi.boateng@example.com',        '07700 900220', '2026-07-15'),
('Megan',     'Oakley',      'megan.oakley@example.com',        '07700 900221', '2026-08-03'),
('Alfie',     'Turnbull',    'alfie.turnbull@example.com',      '07700 900222', '2026-08-11'),
('Zara',      'Ahmed',       'zara.ahmed@example.com',          '07700 900223', '2026-08-29'),
('Ian',       'Mackay',      'ian.mackay@example.com',          '07700 900224', '2026-09-03'),
('Holly',     'Simmons',     'holly.simmons@example.com',       '07700 900225', '2026-09-22'),
('Dev',       'Chauhan',     'dev.chauhan@example.com',         '07700 900226', '2026-10-02'),
('Aoife',     'Brennan',     'aoife.brennan@example.com',       '07700 900227', '2026-10-09'),
('Samuel',    'Okonkwo',     'samuel.okonkwo@example.com',      '07700 900228', '2026-10-20'),
('Lily',      'Thornton',    'lily.thornton@example.com',       '07700 900229', '2026-10-27'),
('Rhys',      'Griffiths',   'rhys.griffiths@example.com',      '07700 900230', '2026-11-04'),
('Ella',      'Kendrick',    'ella.kendrick@example.com',       '07700 900231', '2026-11-10'),
('Mohammed',  'Iqbal',       'mohammed.iqbal@example.com',      '07700 900232', '2026-11-12'),
('Grace',     'O''Neill',    'grace.oneill@example.com',        '07700 900233', '2026-11-17'),
('Tom',       'Ashworth',    'tom.ashworth@example.com',        '07700 900234', '2026-11-18'),
('Freya',     'Lindberg',    'freya.lindberg@example.com',      '07700 900235', '2026-11-21'),
('Dylan',     'Price',       'dylan.price@example.com',         '07700 900236', '2026-11-24'),
('Naomi',     'Sutton',      'naomi.sutton@example.com',        '07700 900237', '2026-03-27'),
('Brandon',   'Scott',       'brandon.scott@example.com',       '07700 900238', '2026-06-25'),
('Yusuf',     'Demir',       'yusuf.demir@example.com',         '07700 900239', '2026-07-30'),
('Chloe',     'Harrington',  'chloe.harrington@example.com',    '07700 900240', '2026-09-30');

-- ---------------------------------------------------------------------
-- Agents (10 new) -> Agent_ID 8..17
-- ---------------------------------------------------------------------
INSERT INTO Agents (Branch_ID, Agent_Name, Agent_Surname, Agent_Job_Role, Agent_Phone_Num, Agent_Email) VALUES
(4, 'Hannah',  'Whitfield', 'Branch Manager',          '07700 900308', 'hannah.whitfield@harbourview.co.uk'),
(4, 'Rory',    'Dawson',    'Sales Negotiator',        '07700 900309', 'rory.dawson@harbourview.co.uk'),
(5, 'Nadia',   'Okafor',    'Branch Manager',          '07700 900310', 'nadia.okafor@harbourview.co.uk'),
(5, 'Liam',    'Pryce',     'Lettings Negotiator',     '07700 900311', 'liam.pryce@harbourview.co.uk'),
(1, 'Megan',   'Doyle',     'Sales Negotiator',        '07700 900312', 'megan.doyle@harbourview.co.uk'),
(1, 'Arjun',   'Sandhu',    'Lettings Negotiator',     '07700 900313', 'arjun.sandhu@harbourview.co.uk'),
(2, 'Ellie',   'Warren',    'Sales Negotiator',        '07700 900314', 'ellie.warren@harbourview.co.uk'),
(2, 'Kieran',  'Frost',     'Lettings Negotiator',     '07700 900315', 'kieran.frost@harbourview.co.uk'),
(3, 'Imogen',  'Lowe',      'Sales Negotiator',        '07700 900316', 'imogen.lowe@harbourview.co.uk'),
(3, 'Samir',   'Haddad',    'Lettings Negotiator',     '07700 900317', 'samir.haddad@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Properties (30 new) -> Prop_ID 11..40
-- ---------------------------------------------------------------------
INSERT INTO Properties (Branch_ID, Tenancy_Type, Property_Info, Postcode, Is_Active, Listing_Date, Property_Size, Bedrooms_Count, Property_Type, Address_Line, EPC_Rating, Price) VALUES
(1, 'Sale', 'Refurbished Victorian semi with loft room',              'PO4 9RH',  TRUE,  '2026-05-04', 118, 4, 'Semi-detached', '22 Kent Road, Southsea',                        'C',  395000.00),
(1, 'Sale', 'Cosy two-bed cottage with courtyard garden',             'PO5 4DL',  FALSE, '2026-06-08',  74, 2, 'Cottage',       '3 Cottage Grove, Southsea',                       'D',  245000.00),
(1, 'Sale', 'Ground floor flat with bay windows',                     'PO5 2JN',  TRUE,  '2026-09-14',  88, 2, 'Flat',           'Flat 2, 15 Florence Road, Southsea',              'B',  210000.00),
(1, 'Let',  'Bright two-bed flat close to the seafront',              'PO5 3LB',  TRUE,  '2026-07-20',  71, 2, 'Flat',           'Flat 9, 4 Clarence Parade, Southsea',             'C',    1350.00),
(1, 'Let',  'Four-bed terrace handy for the university',              'PO4 0EU',  TRUE,  '2026-10-02', 110, 4, 'Terraced',       '58 Chichester Road, Southsea',                    'D',    2400.00),
(1, 'Let',  'Furnished one-bed flat near Eastney beach',              'PO4 9DP',  TRUE,  '2026-11-10',  49, 1, 'Flat',           'Flat 3, 102 Eastney Road, Southsea',             'C',     895.00),
(2, 'Sale', 'Penthouse with river views',                             'SO14 3GR', TRUE,  '2026-08-03',  96, 2, 'Flat',           'Penthouse 31, Regent Court, Southampton',         NULL,  325000.00),
(2, 'Sale', 'Three-bed semi in a good school catchment',              'SO15 5BN', TRUE,  '2026-05-20', 102, 3, 'Semi-detached', '46 Bassett Avenue, Southampton',                 'C',  365000.00),
(2, 'Sale', 'Two-bed terrace with scope to extend',                   'SO17 2QN', TRUE,  '2026-09-28',  79, 2, 'Terraced',       '17 Wilton Road, Southampton',                     'E',  229950.00),
(2, 'Let',  'Furnished flat close to the Common',                     'SO14 7HJ', FALSE, '2026-06-15',  58, 1, 'Flat',           'Flat 2, 27 Commercial Road, Southampton',         'C',    1050.00),
(2, 'Let',  'Spacious three-bed house with garden',                   'SO16 4DT', TRUE,  '2026-10-20', 105, 3, 'Terraced',       '14 Burgess Road, Southampton',                    'D',    1650.00),
(2, 'Let',  'Modern studio with lift access',                         'SO14 3AA', TRUE,  '2026-11-05',  34, 0, 'Studio',         'Studio 4, 19 Western Esplanade, Southampton',     'B',     795.00),
(3, 'Sale', 'Garden flat with private garden',                        'BN2 0PD',  TRUE,  '2026-07-02',  62, 2, 'Flat',           'Flat 1, 14 Upper Rock Gardens, Brighton',         'C',  318000.00),
(3, 'Sale', 'Three-bed Victorian terrace near Hanover',               'BN2 9ST',  TRUE,  '2026-10-09', 112, 3, 'Terraced',       '31 Hanover Crescent, Brighton',                   'D',  455000.00),
(3, 'Sale', 'Two-bed mews house with parking',                        'BN1 1LB',  TRUE,  '2026-11-12',  85, 2, 'Mews House',     '4 Ship Street Mews, Brighton',                    'B',  540000.00),
(3, 'Let',  'Light one-bed flat near Preston Park',                   'BN1 6FR',  TRUE,  '2026-08-18',  48, 1, 'Flat',           'Flat 5, 23 Preston Road, Brighton',               'C',    1150.00),
(3, 'Let',  'Two-bed flat above shops',                               'BN1 1UN',  TRUE,  '2026-06-29',  66, 2, 'Flat',           'Flat 2, 8 Gardner Street, Brighton',              'D',    1475.00),
(3, 'Let',  'Four-bed family house with garden',                      'BN3 5BA',  TRUE,  '2026-09-01', 150, 4, 'Semi-detached', '17 Goldstone Villas, Hove',                       'C',    2650.00),
(4, 'Sale', 'Georgian townhouse close to the Cathedral',              'PO19 1QX', TRUE,  '2026-05-12', 150, 4, 'Townhouse',      '9 Canon Lane, Chichester',                        'C',  690000.00),
(4, 'Sale', 'Three-bed bungalow with level garden',                   'PO19 7PX', TRUE,  '2026-07-14',  98, 3, 'Bungalow',       '6 Stockbridge Road, Chichester',                  'D',  375000.00),
(4, 'Sale', 'Two-bed flat in a converted brewery',                    'PO19 8FZ', TRUE,  '2026-10-26',  72, 2, 'Flat',           'Flat 3, Priory Court, Chichester',                'B',  230000.00),
(4, 'Let',  'Modern two-bed flat, walk to the station',               'PO19 8LT', FALSE, '2026-08-25',  64, 2, 'Flat',           'Flat 8, Basin Road Court, Chichester',            'C',    1095.00),
(4, 'Let',  'Four-bed family house with double garage',               'PO19 7XR', TRUE,  '2026-10-11', 135, 4, 'Detached',       '12 Whyke Lane, Chichester',                       'D',    2350.00),
(4, 'Let',  'Studio flat in the city centre',                         'PO19 8DP', TRUE,  '2026-11-20',  28, 0, 'Studio',         'Studio 5, 22 Southgate, Chichester',              'E',     725.00),
(5, 'Sale', 'Clifftop two-bed flat with sea views',                   'BH2 5JA',  TRUE,  '2026-06-03',  76, 2, 'Flat',           'Flat 4, 11 Undercliff Drive, Bournemouth',        'C',  298000.00),
(5, 'Sale', 'Four-bed detached family home',                          'BH3 7DG',  TRUE,  '2026-09-07', 185, 4, 'Detached',       '28 Woodlands Avenue, Bournemouth',                'B',  585000.00),
(5, 'Sale', 'One-bed apartment near the pier',                        'BH1 3JH',  FALSE, '2026-10-14',  42, 1, 'Flat',           'Flat 12, Pavilion Court, Bournemouth',            'D',  164500.00),
(5, 'Let',  'Two-bed flat with sea-view balcony',                     'BH5 1EE',  TRUE,  '2026-08-12',  60, 2, 'Flat',           'Flat 7, 40 Boscombe Overcliff Drive',             'C',    1000.00),
(5, 'Let',  'Three-bed terrace near Winton high street',              'BH9 2AR',  TRUE,  '2026-10-05',  90, 3, 'Terraced',       '52 Wimborne Road, Bournemouth',                   'D',    1300.00),
(5, 'Let',  'Bright one-bed flat on Richmond Hill',                   'BH2 6EL',  TRUE,  '2026-11-18',  45, 1, 'Flat',           'Flat 2, 10 Richmond Hill, Bournemouth',           'C',     875.00);

-- ---------------------------------------------------------------------
-- Property_Ownership (40 new rows)
-- ---------------------------------------------------------------------
INSERT INTO Property_Ownership (Owner_ID, Prop_ID, Ownership_Pct, Ownership_Start_Date) VALUES
( 9, 11, 100.00, '2016-04-01'),
( 9, 22, 100.00, '2019-09-15'),
(10, 12, 100.00, '2017-02-20'),
(10, 36,  50.00, '2020-05-10'),
(11, 13, 100.00, '2018-11-01'),
(11, 38, 100.00, '2021-01-12'),
(12, 14,  70.00, '2014-07-07'),
(22, 14,  30.00, '2022-03-03'),
(13, 15,  50.00, '2015-08-18'),
(14, 15,  50.00, '2015-08-18'),
(15, 16, 100.00, '2017-10-01'),
(16, 17, 100.00, '2012-06-30'),
(16, 32, 100.00, '2020-12-04'),
(17, 18,  70.00, '2016-01-15'),
(18, 18,  30.00, '2016-01-15'),
(17, 28,  50.00, '2019-04-22'),
(18, 28,  50.00, '2019-04-22'),
(17, 40, 100.00, '2023-08-09'),
(19, 19, 100.00, '2013-03-25'),
(19, 34, 100.00, '2021-06-01'),
(19, 36,  50.00, '2020-05-10'),
(20, 20, 100.00, '2018-07-21'),
(20, 33, 100.00, '2022-10-14'),
(21, 21,  50.00, '2017-05-05'),
(24, 21,  50.00, '2017-05-05'),
(21, 30,  60.00, '2019-02-11'),
(23, 30,  40.00, '2019-02-11'),
(22, 23, 100.00, '2020-01-20'),
(22, 25, 100.00, '2020-01-20'),
(23, 24,  60.00, '2014-09-30'),
(24, 24,  40.00, '2014-09-30'),
(23, 29, 100.00, '2015-11-11'),
(24, 31, 100.00, '2018-03-08'),
(25, 26, 100.00, '2021-09-27'),
(25, 37,  50.00, '2022-04-04'),
(25, 39, 100.00, '2023-02-17'),
(13, 37,  50.00, '2022-04-04'),
( 3, 27, 100.00, '2019-06-20'),
(12, 35,  70.00, '2018-05-17'),
(14, 35,  30.00, '2018-05-17');

-- ---------------------------------------------------------------------
-- Price_Log (15 new) -> Log_ID 7..21
-- ---------------------------------------------------------------------
INSERT INTO Price_Log (Prop_ID, Old_Price, New_Price, Change_Date) VALUES
(11, 415000.00, 399000.00, '2026-07-01'),
(11, 399000.00, 395000.00, '2026-09-20'),
(13, 219000.00, 210000.00, '2026-10-22'),
(15,   2450.00,   2400.00, '2026-11-02'),
(18, 385000.00, 379950.00, '2026-06-30'),
(18, 379950.00, 365000.00, '2026-10-05'),
(22,    825.00,    795.00, '2026-11-20'),
(24, 469950.00, 455000.00, '2026-11-15'),
(27,   1395.00,   1475.00, '2026-08-14'),
(29, 725000.00, 710000.00, '2026-07-20'),
(29, 710000.00, 690000.00, '2026-10-08'),
(31, 239500.00, 230000.00, '2026-11-18'),
(33,   2450.00,   2350.00, '2026-11-06'),
(36, 595000.00, 585000.00, '2026-11-10'),
(39,   1350.00,   1300.00, '2026-11-12');

-- ---------------------------------------------------------------------
-- Requirements (25 new) -> Requirement_ID 9..33
-- ---------------------------------------------------------------------
INSERT INTO Requirements (Client_ID, Tenancy_Type, Property_Type, Min_Bedrooms, Max_Price, Preferred_Area, Notes) VALUES
(11, 'Sale', 'Terraced',      3,  420000.00, 'Southsea',     'Wants a garden'),
(12, 'Let',  'Flat',          1,    1300.00, 'Southsea',     NULL),
(13, 'Sale', 'Semi-detached', 3,  400000.00, 'Southampton',  'Chain-free preferred'),
(14, 'Let',  'Terraced',      3,    1800.00, 'Portswood',    NULL),
(15, 'Sale', 'Flat',          2,  260000.00, 'Brighton',     'Balcony essential'),
(15, 'Let',  'Flat',          1,    1200.00, 'Brighton',     NULL),
(16, 'Let',  'Studio',        0,     900.00, 'Chichester',   'Works nights'),
(17, 'Sale', 'Bungalow',      2,  380000.00, 'Chichester',   'Level access needed'),
(18, 'Let',  'Flat',          2,    1500.00, 'Bournemouth',  NULL),
(19, 'Sale', 'Detached',      4,  650000.00, 'Chichester',   NULL),
(20, 'Let',  'Terraced',      3,    1600.00, 'Southampton',  'Off-street parking wanted'),
(21, 'Sale', 'Flat',          1,  180000.00, 'Southampton',  NULL),
(22, 'Sale', 'Townhouse',     3,  600000.00, 'Brighton',     'Period features preferred'),
(23, 'Let',  'Flat',          1,    1100.00, 'Hove',         'Close to Hove station'),
(24, 'Sale', 'Bungalow',      2,  340000.00, 'Chichester',   NULL),
(25, 'Let',  'Flat',          2,    1100.00, 'Bournemouth',  'Pets welcome'),
(26, 'Sale', 'Detached',      4,  550000.00, 'Bournemouth',  'Home office needed'),
(27, 'Let',  'Flat',          2,    1400.00, 'Brighton',     NULL),
(28, 'Sale', 'Flat',          2,  250000.00, 'Southsea',     'Buy-to-let investor'),
(29, 'Let',  'Studio',        0,     850.00, 'Southampton',   NULL),
(30, 'Sale', 'Semi-detached', 3,  320000.00, 'Cosham',       NULL),
(31, 'Let',  'Terraced',      2,    1250.00, 'Southsea',     'Garden for a dog'),
(32, 'Sale', 'Terraced',      3,  290000.00, 'Southampton',  NULL),
(33, 'Let',  'Flat',          1,     950.00, 'Brighton',     'Quiet street preferred'),
(37, 'Sale', 'Flat',          2,  330000.00, 'Brighton',     NULL);

-- ---------------------------------------------------------------------
-- Viewings (46 new) -> Booking_ID 13..58
-- ---------------------------------------------------------------------
INSERT INTO Viewings (Prop_ID, Viewing_Status, Viewing_Date, Viewing_Time, Agent_ID) VALUES
(11, 'Completed', '2026-05-16', '10:00', 12),
(11, 'Completed', '2026-06-03', '14:00',  1),
(11, 'Booked',    '2026-12-02', '11:00',  2),
(12, 'Completed', '2026-06-20', '16:30',  2),
(12, 'Completed', '2026-07-04', '12:00',  2),
(13, 'Completed', '2026-09-26', '09:30', 12),
(13, 'Cancelled', '2026-10-08', '17:00', 12),
(13, 'Completed', '2026-11-04', '11:00', 12),
(14, 'Completed', '2026-08-05', '10:30',  3),
(14, 'Completed', '2026-08-14', '18:00', 13),
(14, 'Booked',    '2026-12-04', '09:30',  3),
(15, 'Completed', '2026-10-17', '15:30', 13),
(16, 'Completed', '2026-11-24', '13:00', 13),
(16, 'Booked',    '2026-12-05', '10:00',  3),
(18, 'Completed', '2026-06-06', '11:00',  5),
(18, 'Cancelled', '2026-06-15', '17:30', 14),
(18, 'Completed', '2026-07-12', '14:00',  4),
(19, 'Completed', '2026-10-10', '10:00',  5),
(19, 'Completed', '2026-11-07', '16:00', 14),
(20, 'Completed', '2026-07-01', '12:00', 15),
(20, 'Completed', '2026-07-09', '15:00', 15),
(21, 'Completed', '2026-11-03', '10:30', 15),
(21, 'Booked',    '2026-12-08', '13:00',  4),
(22, 'Completed', '2026-11-21', '11:30', 15),
(23, 'Completed', '2026-07-25', '10:00', 16),
(23, 'Completed', '2026-08-08', '17:00',  6),
(24, 'Completed', '2026-10-24', '11:00', 16),
(24, 'Completed', '2026-11-13', '14:30',  6),
(26, 'Completed', '2026-09-02', '10:00',  7),
(27, 'Completed', '2026-07-22', '09:30', 17),
(28, 'Completed', '2026-09-19', '15:00',  7),
(28, 'Booked',    '2026-12-03', '11:00',  7),
(29, 'Completed', '2026-05-28', '10:00',  8),
(29, 'Completed', '2026-06-18', '13:00',  9),
(30, 'Completed', '2026-08-20', '11:00',  9),
(31, 'Completed', '2026-11-11', '16:00',  9),
(32, 'Completed', '2026-09-08', '12:00',  8),
(32, 'Cancelled', '2026-09-15', '10:00',  8),
(33, 'Completed', '2026-10-30', '10:30',  9),
(35, 'Completed', '2026-06-19', '11:00', 10),
(35, 'Completed', '2026-07-03', '16:30', 10),
(36, 'Completed', '2026-09-27', '14:00', 10),
(36, 'Booked',    '2026-12-06', '10:00', 10),
(37, 'Completed', '2026-10-28', '11:00', 10),
(38, 'Completed', '2026-09-03', '15:30', 11),
(39, 'Completed', '2026-10-20', '12:00', 11);

-- ---------------------------------------------------------------------
-- Clients_Viewings (58 new rows)
-- ---------------------------------------------------------------------
INSERT INTO Clients_Viewings (Client_ID, Booking_ID, Attended, Client_Feedback, Client_Follow_Up) VALUES
(11, 13, TRUE,  'Liked the loft conversion potential',               TRUE),
(37, 13, TRUE,  'Good light, lovely kitchen',                        FALSE),
(12, 14, TRUE,  'Loft room is a great bonus',                        TRUE),
(14, 14, TRUE,  'Garden is smaller than listed',                     FALSE),
(15, 15, FALSE, NULL,                                                FALSE),
(16, 16, TRUE,  'Gorgeous courtyard, damp in back bedroom',         TRUE),
(17, 17, TRUE,  'Good value, wants a survey',                        FALSE),
(18, 17, TRUE,  'Cute cottage, a bit cramped for two',               FALSE),
(19, 18, TRUE,  'Bright and well laid out',                          FALSE),
(12, 18, TRUE,  'Good for a family, small hallway',                  FALSE),
(20, 19, FALSE, NULL,                                                FALSE),
(21, 20, TRUE,  'Wants a parking space, small kitchen',              FALSE),
(11, 21, TRUE,  'Bright and close to the seafront',                  FALSE),
(22, 22, TRUE,  'Wants to view again with partner',                  TRUE),
(23, 23, FALSE, NULL,                                                FALSE),
(24, 24, TRUE,  'Four beds, but needs a deep clean',                 FALSE),
(30, 25, TRUE,  'Modern kitchen, small second bedroom',              TRUE),
(31, 25, TRUE,  'Easy commute to the ferry',                         FALSE),
(32, 26, FALSE, NULL,                                                FALSE),
(13, 27, TRUE,  'Good school catchment, kitchen dated',              FALSE),
(37, 27, TRUE,  'Garden is a good size',                             TRUE),
(16, 28, FALSE, NULL,                                                FALSE),
(19, 29, TRUE,  'Needs a new boiler, otherwise fine',                TRUE),
(21, 30, TRUE,  'Scope to extend, but tight budget',                 FALSE),
(26, 31, TRUE,  'Garden smaller than hoped',                         FALSE),
(14, 32, TRUE,  'Good storage, short walk to the Common',            FALSE),
(13, 33, TRUE,  'Cosy, would like a longer lease',                   FALSE),
(27, 34, TRUE,  'Good kitchen, parking is a plus',                   TRUE),
(28, 35, FALSE, NULL,                                                FALSE),
(29, 36, TRUE,  'Studio is bright but a bit small',                  FALSE),
(20, 37, TRUE,  'Nice garden, a little damp',                        TRUE),
(17, 38, TRUE,  'Garden flat works for us',                          FALSE),
(22, 39, TRUE,  'Period features are lovely',                        FALSE),
(23, 40, TRUE,  'Very impressed, wants a second look',               TRUE),
(25, 40, TRUE,  'Impressed by the period features',                  TRUE),
(21, 41, TRUE,  'Good storage, quiet street',                        FALSE),
(18, 42, TRUE,  'Balcony is a plus, bills unclear',                  FALSE),
(15, 43, TRUE,  'Good light, quiet street',                          TRUE),
(26, 44, FALSE, NULL,                                                FALSE),
(16, 45, TRUE,  'Beautiful proportions, big kitchen',                TRUE),
(37, 46, TRUE,  'Garden is the best part',                           FALSE),
(19, 47, TRUE,  'Bungalow suits us, level access good',              FALSE),
(28, 48, TRUE,  'Good first purchase, wants a survey',               TRUE),
(23, 49, TRUE,  'Bit small for two, but well kept',                  FALSE),
(14, 50, FALSE, NULL,                                                FALSE),
(27, 51, TRUE,  'Large family house, garden is great',               TRUE),
(28, 51, TRUE,  'Loved the double garage',                           FALSE),
(12, 52, TRUE,  'Sea views, small second bedroom',                   FALSE),
(18, 53, TRUE,  'Balcony nice, wants to check service charges',      TRUE),
(13, 53, TRUE,  'Friendly agent, balcony nice',                      FALSE),
(21, 54, TRUE,  'Lovely big garden, good for kids',                  TRUE),
(20, 54, TRUE,  'Like the study space',                              FALSE),
(39, 55, FALSE, NULL,                                                FALSE),
(40, 55, FALSE, NULL,                                                FALSE),
(38, 56, TRUE,  'Quick viewing, one bed is fine',                    FALSE),
(39, 57, TRUE,  'Balcony is lovely',                                 TRUE),
(37, 57, TRUE,  'Sea breeze, flat needs decorating',                 FALSE),
(40, 58, TRUE,  'Good storage, maybe too small',                     FALSE);

-- ---------------------------------------------------------------------
-- Offers (30 new) -> Offer_ID 11..40
-- ---------------------------------------------------------------------
INSERT INTO Offers (Client_ID, Offer_Date, Offer_Amount, Contract_Start, Contract_End, Offer_Status, Prop_ID, Agent_ID) VALUES
(11, '2026-06-12', 372000.00, NULL,         NULL,         'Rejected', 11,  1),
(14, '2026-06-20', 380000.00, NULL,         NULL,         'Pending',  11,  2),
(12, '2026-07-09', 225000.00, '2026-09-30', NULL,         'Accepted', 12,  2),
(17, '2026-07-10', 212000.00, NULL,         NULL,         'Rejected', 12,  2),
(13, '2026-10-05', 190000.00, NULL,         NULL,         'Pending',  13, 12),
(19, '2026-11-08', 200000.00, NULL,         NULL,         'Rejected', 13, 12),
(21, '2026-08-20',   1260.00, NULL,         NULL,         'Rejected', 14,  3),
(11, '2026-08-09',   1300.00, NULL,         NULL,         'Pending',  14,  3),
(14, '2026-07-03',   1000.00, '2026-08-01', '2027-01-31', 'Accepted', 20, 15),
(16, '2026-07-02', 330000.00, NULL,         NULL,         'Rejected', 18,  5),
(19, '2026-07-20', 345000.00, NULL,         NULL,         'Pending',  18,  4),
(21, '2026-10-14', 210000.00, NULL,         NULL,         'Rejected', 19,  5),
(26, '2026-11-10', 220000.00, NULL,         NULL,         'Pending',  19, 14),
(28, '2026-11-15',   1550.00, NULL,         NULL,         'Pending',  21, 15),
(29, '2026-11-23',    760.00, NULL,         NULL,         'Pending',  22, 15),
(20, '2026-08-02', 296000.00, NULL,         NULL,         'Rejected', 23, 16),
(17, '2026-08-10', 305000.00, NULL,         NULL,         'Pending',  23,  6),
(23, '2026-11-14', 430000.00, NULL,         NULL,         'Pending',  24, 16),
(21, '2026-09-04',   1100.00, NULL,         NULL,         'Pending',  26,  7),
(18, '2026-07-24',   1400.00, NULL,         NULL,         'Rejected', 27, 17),
(37, '2026-10-20', 630000.00, NULL,         NULL,         'Pending',  29,  9),
(19, '2026-08-24', 350000.00, NULL,         NULL,         'Rejected', 30,  9),
(28, '2026-11-19', 218000.00, NULL,         NULL,         'Pending',  31,  9),
(23, '2026-09-10',   1050.00, '2026-10-01', '2027-03-31', 'Accepted', 32,  8),
(12, '2026-07-08', 270000.00, NULL,         NULL,         'Rejected', 35, 10),
(21, '2026-10-02', 560000.00, NULL,         NULL,         'Pending',  36, 10),
(38, '2026-10-29', 152000.00, '2026-12-14', NULL,         'Accepted', 37, 10),
(39, '2026-09-05',    920.00, NULL,         NULL,         'Pending',  38, 11),
(40, '2026-11-14',   1250.00, NULL,         NULL,         'Pending',  39, 11),
(39, '2026-11-25',    830.00, NULL,         NULL,         'Pending',  40, 11);

-- ---------------------------------------------------------------------
-- Counter_Offers (15 new) -> Counter_Offer_ID 7..21
-- ---------------------------------------------------------------------
INSERT INTO Counter_Offers (Offer_ID, Counter_Offer_Amount, Counter_Offer_Status, Counter_Offer_Date) VALUES
(12, 388000.00, 'Rejected', '2026-06-23'),
(12, 391000.00, 'Pending',  '2026-06-26'),
(18,   1325.00, 'Rejected', '2026-08-11'),
(18,   1340.00, 'Pending',  '2026-08-14'),
(21, 353000.00, 'Rejected', '2026-07-24'),
(21, 358000.00, 'Rejected', '2026-07-29'),
(21, 362000.00, 'Pending',  '2026-08-02'),
(23, 226000.00, 'Pending',  '2026-11-12'),
(28, 447500.00, 'Pending',  '2026-11-16'),
(31, 660000.00, 'Rejected', '2026-10-22'),
(31, 672500.00, 'Pending',  '2026-10-26'),
(33, 224000.00, 'Pending',  '2026-11-21'),
(36, 575000.00, 'Pending',  '2026-10-06'),
(39,   1275.00, 'Rejected', '2026-11-16'),
(39,   1290.00, 'Pending',  '2026-11-18');


-- ---------------------------------------------------------------------
-- Maintenance (23)  -> Req_ID 1..23
-- Only 'Let' properties (managed lettings). Dates are after each Listing_Date.
-- Completed: cost and Completed_Date set. In Progress / Open: both NULL.
-- Props 6, 20 and 32 (let out, tenants in) have the most requests.
-- Several Let properties (3, 10, 16, 22, 34, 40) have no requests.
-- ---------------------------------------------------------------------
INSERT INTO Maintenance (Prop_ID, Req_Date, Req_Info, Req_Status, Req_Cost, Completed_Date) VALUES
(2,  '2026-09-18', 'Balcony door lock sticking',                       'Completed',    85.00, '2026-09-22'),
(2,  '2026-11-21', 'Extractor fan in bathroom not working',            'Open',          NULL, NULL),
(6,  '2026-09-12', 'Boiler not heating water',                         'Completed',   420.00, '2026-09-15'),
(6,  '2026-10-03', 'Broken window latch in front bedroom',             'Completed',    65.00, '2026-10-06'),
(6,  '2026-11-08', 'Damp patch on kitchen ceiling',                    'In Progress',   NULL, NULL),
(6,  '2026-11-26', 'Smoke alarm beeping on landing',                   'Open',          NULL, NULL),
(8,  '2026-10-20', 'Shower tray cracked',                              'Completed',   310.00, '2026-10-29'),
(14, '2026-08-02', 'Washing machine leaking',                          'Completed',   150.00, '2026-08-05'),
(14, '2026-11-14', 'Radiator in living room cold',                     'In Progress',   NULL, NULL),
(15, '2026-10-16', 'Front door frame swollen, door will not close',    'Completed',   240.00, '2026-10-21'),
(20, '2026-08-10', 'Dripping kitchen tap',                             'Completed',    55.00, '2026-08-11'),
(20, '2026-09-30', 'Oven element failed',                              'Completed',   135.00, '2026-10-04'),
(20, '2026-11-17', 'Mould around bedroom window',                      'In Progress',   NULL, NULL),
(21, '2026-11-02', 'Fence panel blown down in garden',                 'Completed',   180.00, '2026-11-09'),
(26, '2026-09-05', 'Toilet cistern running constantly',                'Completed',    70.00, '2026-09-07'),
(27, '2026-07-14', 'Electric socket in hallway not working',           'Completed',    95.00, '2026-07-16'),
(28, '2026-10-12', 'Gutter blocked and overflowing',                   'Completed',   120.00, '2026-10-18'),
(28, '2026-11-24', 'Loft hatch hinge broken',                          'Open',          NULL, NULL),
(32, '2026-10-15', 'Intercom not buzzing flat 8',                      'Completed',   160.00, '2026-10-20'),
(32, '2026-11-19', 'Bathroom tiles loose behind sink',                 'Open',          NULL, NULL),
(33, '2026-11-03', 'Garage door spring snapped',                       'Completed',   275.00, '2026-11-12'),
(38, '2026-09-25', 'Balcony railing loose',                            'Completed',   210.00, '2026-10-01'),
(39, '2026-10-28', 'Kitchen drain blocked',                            'Completed',    90.00, '2026-10-30');
