INSERT INTO position (name, access_level) VALUES
    ('Mission Commander', 100),
    ('Pilot', 80),
    ('Engineer', 60),
    ('Medic', 50),
    ('Scientist', 55),
    ('Technician', 40),
    ('Security Officer', 65);

INSERT INTO equipment_type (name, min_access_level) VALUES
    ('Weapon System', 65),
    ('Medical Equipment', 45),
    ('Engineering Tool', 40),
    ('Communication Device', 30),
    ('Scientific Instrument', 50),
    ('Life Support', 60),
    ('Navigation System', 70);

INSERT INTO vehicle_category (name, min_access_level) VALUES
    ('Rover', 50),
    ('Spacecraft', 80),
    ('Drone', 40),
    ('Landing Module', 70),
    ('Cargo Vehicle', 45);

INSERT INTO system_type (name, unit_of_measurement, min_access_level) VALUES
    ('Temperature', 'Celsius', 30),
    ('Pressure', 'PSI', 40),
    ('Oxygen Level', 'Percentage', 50),
    ('Power Consumption', 'kW', 45),
    ('Radiation Level', 'mSv', 60),
    ('Fuel Level', 'Liters', 55);

INSERT INTO system_status (status_code, description) VALUES
    (0, 'Offline'),
    (1, 'Online'),
    (2, 'Warning'),
    (3, 'Critical'),
    (4, 'Maintenance'),
    (5, 'Standby');

INSERT INTO location (name, description) VALUES
    ('Main Base Alpha', 'Primary research facility'),
    ('Mining Station Beta', 'Resource extraction point'),
    ('Observatory Gamma', 'Astronomical observation post'),
    ('Landing Zone Delta', 'Spacecraft landing area'),
    ('Medical Bay', 'Medical treatment facility'),
    ('Engineering Section', 'Technical maintenance area'),
    ('Command Center', 'Mission control hub');

INSERT INTO craw_member (position_id, name) VALUES
    (1, 'Sarah Mitchell'),
    (2, 'James Chen'),
    (3, 'Maria Rodriguez'),
    (4, 'Ahmed Hassan'),
    (5, 'Emily Watson'),
    (6, 'Alex Kim'),
    (7, 'Marcus Johnson'),
    (3, 'Nina Patel'),
    (5, 'Robert Taylor'),
    (2, 'Lisa Anderson');

INSERT INTO equipment (equipment_type_id, name, wear_status) VALUES
    (1, 'Plasma Rifle XR-5', 'Good'),
    (1, 'Laser Pistol M3', 'Excellent'),
    (2, 'Medical Scanner Pro', 'Good'),
    (2, 'Emergency Kit Delta', 'Fair'),
    (3, 'Welding Tool T-100', 'Fair'),
    (3, 'Diagnostic Scanner', 'Good'),
    (4, 'Radio Transmitter X7', 'Excellent'),
    (4, 'Emergency Beacon', 'Good'),
    (5, 'Spectrometer V2', 'Good'),
    (5, 'Sample Analyzer', 'Fair'),
    (6, 'Oxygen Generator', 'Good'),
    (6, 'Air Filter System', 'Excellent'),
    (7, 'GPS Navigator', 'Excellent'),
    (7, 'Orbital Compass', 'Good');

INSERT INTO vehicle (vehicle_category_id, name) VALUES
    (1, 'Explorer-1'),
    (1, 'Scout-2'),
    (2, 'Alpha'),
    (3, 'Recon-1'),
    (3, 'Survey-2'),
    (4, 'Module-3'),
    (5, 'Hauler-1'),
    (5, 'Hauler-2');

-- 10. SYSTEM (системы транспорта)
INSERT INTO system (vehicle_id, system_type_id, criticality_level) VALUES
    (1, 1, 5),
    (1, 2, 8),
    (1, 3, 10),
    (2, 1, 5),
    (2, 6, 9),
    (3, 3, 10),
    (3, 4, 7),
    (3, 6, 10),
    (4, 4, 6),
    (5, 5, 8),
    (6, 2, 9),
    (6, 3, 10),
    (7, 6, 8),
    (8, 1, 4);

INSERT INTO equipment_issue (member_id, equipment_id, issue_date, return_date) VALUES
    (1, 1, '2025-01-15 08:00:00', NULL),
    (7, 2, '2025-02-01 09:30:00', '2025-02-05 17:00:00'),
    (4, 3, '2025-01-20 10:00:00', NULL),
    (4, 4, '2025-02-10 11:00:00', '2025-02-12 14:00:00'),
    (3, 5, '2025-01-25 08:30:00', '2025-01-28 16:00:00'),
    (6, 6, '2025-02-15 09:00:00', NULL),
    (1, 7, '2025-01-10 07:00:00', NULL),
    (2, 13, '2025-02-05 08:00:00', '2025-02-08 18:00:00'),
    (5, 9, '2025-02-12 10:00:00', NULL),
    (8, 11, '2025-01-30 08:00:00', NULL);

INSERT INTO vehicle_assignment (member_id, vehicle_id, start_date, end_date) VALUES
    (2, 1, '2025-01-15 06:00:00', '2025-01-20 18:00:00'),
    (3, 1, '2025-02-01 06:00:00', NULL),
    (2, 3, '2025-01-10 08:00:00', '2025-01-12 20:00:00'),
    (1, 3, '2025-02-15 09:00:00', NULL),
    (6, 4, '2025-01-25 10:00:00', '2025-01-25 16:00:00'),
    (9, 5, '2025-02-08 07:00:00', '2025-02-10 19:00:00'),
    (2, 6, '2025-01-05 05:00:00', '2025-01-07 22:00:00'),
    (10, 7, '2025-02-12 06:00:00', NULL),
    (3, 8, '2025-01-28 08:00:00', '2025-02-02 17:00:00');

INSERT INTO system_check (system_status_id, system_id, value, date) VALUES
    (1, 1, 22, '2025-02-15 08:00:00'),
    (1, 2, 14.7, '2025-02-15 08:00:00'),
    (1, 3, 98, '2025-02-15 08:00:00'),
    (2, 4, 25, '2025-02-15 09:00:00'),
    (1, 5, 85, '2025-02-15 09:00:00'),
    (1, 6, 95, '2025-02-15 10:00:00'),
    (3, 7, 45, '2025-02-15 10:00:00'),
    (1, 8, 78, '2025-02-15 10:00:00'),
    (1, 9, 12, '2025-02-15 11:00:00'),
    (2, 10, 0.5, '2025-02-15 11:00:00'),
    (1, 11, 14.5, '2025-02-15 12:00:00'),
    (1, 12, 99, '2025-02-15 12:00:00'),
    (4, 13, 15, '2025-02-15 13:00:00'),
    (1, 14, 20, '2025-02-15 13:00:00');

INSERT INTO location_assignment (location_id, member_id, start_date, end_date) VALUES
    (7, 1, '2025-01-01 00:00:00', NULL),
    (4, 2, '2025-01-15 06:00:00', '2025-01-20 18:00:00'),
    (6, 3, '2025-01-10 08:00:00', NULL),
    (5, 4, '2025-01-05 00:00:00', NULL),
    (2, 5, '2025-02-01 08:00:00', '2025-02-15 17:00:00'),
    (6, 6, '2025-01-20 08:00:00', NULL),
    (1, 7, '2025-01-08 00:00:00', NULL),
    (3, 9, '2025-02-10 08:00:00', NULL),
    (1, 8, '2025-01-25 08:00:00', '2025-02-05 17:00:00'),
    (4, 10, '2025-02-12 06:00:00', NULL);

INSERT INTO radio_command (sender_id, receiver_id, message, date, radio_wave) VALUES
    (1, 2, 'Prepare for departure at 0600 hours', '2025-02-15 18:00:00', 145),
    (1, 3, 'Check rover systems before mission', '2025-02-14 14:30:00', 145),
    (2, 1, 'Rover ready for deployment', '2025-02-15 05:45:00', 145),
    (4, 1, 'Medical bay fully stocked', '2025-02-13 10:00:00', 146),
    (5, 1, 'Samples collected from sector 7', '2025-02-12 16:20:00', 147),
    (3, 6, 'Need assistance with engine repair', '2025-02-11 09:15:00', 148),
    (1, 7, 'Increase security patrol frequency', '2025-02-10 08:00:00', 145),
    (2, 10, 'Flight schedule updated', '2025-02-09 11:30:00', 145),
    (7, 1, 'All perimeter checks complete', '2025-02-08 20:00:00', 145),
    (6, 3, 'Diagnostic complete, systems nominal', '2025-02-07 15:45:00', 148),
    (1, 4, 'Emergency drill scheduled for tomorrow', '2025-02-06 12:00:00', 145),
    (9, 5, 'New data from observatory available', '2025-02-05 14:00:00', 147);