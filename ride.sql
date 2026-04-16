CREATE TABLE drivers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT,
    car_model TEXT,
    plate_number TEXT UNIQUE,
    available BOOLEAN DEFAULT TRUE
);

CREATE TABLE riders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT,
    phone TEXT
);

CREATE TABLE rides (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    rider_id INTEGER,
    driver_id INTEGER,
    pickup_location TEXT,
    drop_location TEXT,
    fare REAL,
    status TEXT DEFAULT 'requested',

    FOREIGN KEY(rider_id) REFERENCES riders(id),
    FOREIGN KEY(driver_id) REFERENCES drivers(id)
);

CREATE INDEX idx_driver_available ON drivers(available);
