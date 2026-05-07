DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS prescriptions;
DROP TABLE IF EXISTS lab_orders;
DROP TABLE IF EXISTS procedures;
DROP TABLE IF EXISTS visits;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS user_actions;

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    national_id TEXT,
    full_name TEXT NOT NULL,
    birth_date TEXT,
    phone TEXT,
    created_at TEXT
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    doctor_name TEXT NOT NULL,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE visits (
    visit_id INTEGER PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    department_id INTEGER NOT NULL,
    doctor_id INTEGER,
    visit_date TEXT NOT NULL,
    diagnosis_code TEXT,
    status TEXT,
    discharge_time TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE procedures (
    procedure_id INTEGER PRIMARY KEY,
    visit_id INTEGER NOT NULL,
    procedure_code TEXT NOT NULL,
    procedure_name TEXT NOT NULL,
    amount REAL NOT NULL,
    is_package_included INTEGER DEFAULT 0,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

CREATE TABLE lab_orders (
    lab_order_id INTEGER PRIMARY KEY,
    visit_id INTEGER NOT NULL,
    test_name TEXT NOT NULL,
    result_status TEXT,
    critical_value INTEGER DEFAULT 0,
    approved_by_doctor INTEGER DEFAULT 0,
    action_note TEXT,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

CREATE TABLE prescriptions (
    prescription_id INTEGER PRIMARY KEY,
    visit_id INTEGER NOT NULL,
    medicine_name TEXT NOT NULL,
    e_signature_status TEXT,
    created_at TEXT,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

CREATE TABLE invoices (
    invoice_id INTEGER PRIMARY KEY,
    visit_id INTEGER NOT NULL,
    invoice_date TEXT,
    invoice_status TEXT,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

CREATE TABLE invoice_items (
    invoice_item_id INTEGER PRIMARY KEY,
    invoice_id INTEGER NOT NULL,
    procedure_id INTEGER NOT NULL,
    procedure_code TEXT NOT NULL,
    amount REAL NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id),
    FOREIGN KEY (procedure_id) REFERENCES procedures(procedure_id)
);

CREATE TABLE user_actions (
    action_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL,
    module_name TEXT NOT NULL,
    action_type TEXT NOT NULL,
    action_time TEXT NOT NULL,
    description TEXT
);