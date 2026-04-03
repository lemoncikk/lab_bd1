CREATE TABLE position (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    access_level INT NOT NULL
);

CREATE TABLE equipment_type (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    min_access_level INT NOT NULL
);

CREATE TABLE vehicle_category (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    min_access_level INT NOT NULL
);

CREATE TABLE system_type (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    unit_of_measurement TEXT NOT NULL,
    min_access_level INT NOT NULL
);

CREATE TABLE system_status (
    id SERIAL PRIMARY KEY,
    status_code INT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE location (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE craw_member (
    id SERIAL PRIMARY KEY,
    position_id INT NOT NULL,
    name TEXT NOT NULL,
    FOREIGN KEY (position_id) REFERENCES position(id)
);

CREATE TABLE equipment (
    id SERIAL PRIMARY KEY,
    equipment_type_id INT NOT NULL,
    name TEXT NOT NULL,
    wear_status TEXT NOT NULL,
    FOREIGN KEY (equipment_type_id) REFERENCES equipment_type(id)
);

CREATE TABLE vehicle (
    id SERIAL PRIMARY KEY,
    vehicle_category_id INT NOT NULL,
    name TEXT NOT NULL,
    FOREIGN KEY (vehicle_category_id) REFERENCES vehicle_category(id)
);

CREATE TABLE system (
    id SERIAL PRIMARY KEY,
    vehicle_id INT NOT NULL,
    system_type_id INT NOT NULL,
    criticality_level INT NOT NULL,
    FOREIGN KEY (vehicle_id) REFERENCES vehicle(id),
    FOREIGN KEY (system_type_id) REFERENCES system_type(id)
);

CREATE TABLE equipment_issue (
    id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    equipment_id INT NOT NULL,
    issue_date TIMESTAMPTZ NOT NULL,
    return_date TIMESTAMPTZ,
    FOREIGN KEY (member_id) REFERENCES craw_member(id),
    FOREIGN KEY (equipment_id) REFERENCES equipment(id)
);

CREATE TABLE vehicle_assignment (
    id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    start_date TIMESTAMPTZ NOT NULL,
    end_date TIMESTAMPTZ,
    FOREIGN KEY (member_id) REFERENCES craw_member(id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicle(id)
);

CREATE TABLE system_check (
    id SERIAL PRIMARY KEY,
    system_status_id INT NOT NULL,
    system_id INT NOT NULL,
    value INT NOT NULL,
    date TIMESTAMPTZ NOT NULL,
    FOREIGN KEY (system_status_id) REFERENCES system_status(id),
    FOREIGN KEY (system_id) REFERENCES system(id)
);

CREATE TABLE location_assignment (
    id SERIAL PRIMARY KEY,
    location_id INT NOT NULL,
    member_id INT NOT NULL,
    start_date TIMESTAMPTZ NOT NULL,
    end_date TIMESTAMPTZ,
    FOREIGN KEY (location_id) REFERENCES location(id),
    FOREIGN KEY (member_id) REFERENCES craw_member(id)
);

CREATE TABLE radio_command (
    id SERIAL PRIMARY KEY,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    message TEXT NOT NULL,
    date TIMESTAMPTZ NOT NULL,
    radio_wave INT NOT NULL,
    FOREIGN KEY (sender_id) REFERENCES craw_member(id),
    FOREIGN KEY (receiver_id) REFERENCES craw_member(id)
);