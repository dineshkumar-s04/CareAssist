CREATE DATABASE IF NOT EXISTS careassist;
USE careassist;


CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    role ENUM('PATIENT','PROVIDER','INSURANCE','ADMIN') NOT NULL,
    account_status ENUM('ACTIVE','BLOCKED') DEFAULT 'ACTIVE',
    profile_pic VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    dob DATE,
    gender ENUM('MALE','FEMALE','OTHER'),
    symptoms TEXT,
    treatment TEXT,
    address TEXT,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE providers (
    provider_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    hospital_name VARCHAR(150),
    license_number VARCHAR(100),
    specialization VARCHAR(100),
    address TEXT,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE insurance_companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    company_name VARCHAR(150),
    license_number VARCHAR(100),
    address TEXT,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE insurance_plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    plan_name VARCHAR(100) NOT NULL,
    coverage_amount DECIMAL(12,2) NOT NULL,
    premium DECIMAL(12,2) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id)
        REFERENCES insurance_companies(company_id)
        ON DELETE CASCADE
);


CREATE TABLE patient_insurance (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    plan_id INT NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    expiry_date DATE NOT NULL,
    coverage_used DECIMAL(12,2) DEFAULT 0.00,
    status ENUM('ACTIVE','INACTIVE','EXPIRED') DEFAULT 'ACTIVE',

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON DELETE CASCADE,

    FOREIGN KEY (plan_id)
        REFERENCES insurance_plans(plan_id)
        ON DELETE CASCADE,

    CONSTRAINT uk_patient_plan
        UNIQUE(patient_id, plan_id)
);


CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    invoice_number VARCHAR(50) UNIQUE NOT NULL,
    patient_id INT NOT NULL,
    provider_id INT NOT NULL,

    consultation_fee DECIMAL(10,2) DEFAULT 0.00,
    diagnostic_test_fee DECIMAL(10,2) DEFAULT 0.00,
    scan_fee DECIMAL(10,2) DEFAULT 0.00,
    medicine_fee DECIMAL(10,2) DEFAULT 0.00,

    tax DECIMAL(10,2) DEFAULT 0.00,
    total_amount DECIMAL(12,2) NOT NULL,

    status ENUM('PENDING','PAID') DEFAULT 'PENDING',

    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    FOREIGN KEY (provider_id)
        REFERENCES providers(provider_id)
);


CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,

    patient_id INT NOT NULL,
    invoice_id INT NOT NULL,
    company_id INT NOT NULL,

    claim_amount DECIMAL(12,2) NOT NULL,

    diagnosis TEXT,
    treatment_details TEXT,

    claim_date DATE NOT NULL,

    status ENUM('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',

    approved_date DATE,
    rejection_reason TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    FOREIGN KEY (invoice_id)
        REFERENCES invoices(invoice_id),

    FOREIGN KEY (company_id)
        REFERENCES insurance_companies(company_id)
);


CREATE TABLE claim_documents (
    document_id INT PRIMARY KEY AUTO_INCREMENT,
    claim_id INT NOT NULL,
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (claim_id)
        REFERENCES claims(claim_id)
        ON DELETE CASCADE
);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    claim_id INT NOT NULL,

    amount DECIMAL(12,2) NOT NULL,

    payment_date DATE,

    status ENUM('INITIATED','COMPLETED','FAILED')
        DEFAULT 'INITIATED',

    transaction_ref VARCHAR(100),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (claim_id)
        REFERENCES claims(claim_id)
);


CREATE TABLE password_reset_tokens (
    token_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT NOT NULL,

    token VARCHAR(255) NOT NULL,

    expiry_time TIMESTAMP NOT NULL,

    used BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT NOT NULL,

    message TEXT NOT NULL,

    type ENUM(
        'LOGIN',
        'REGISTRATION',
        'INVOICE',
        'CLAIM',
        'PAYMENT'
    ) NOT NULL,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


CREATE INDEX idx_claim_patient
ON claims(patient_id);

CREATE INDEX idx_claim_status
ON claims(status);

CREATE INDEX idx_invoice_patient
ON invoices(patient_id);

CREATE INDEX idx_notification_user
ON notifications(user_id);


INSERT INTO users
(name,email,password,phone,role)
VALUES
(
'Admin',
'admin@careassist.com',
'$2a$10$examplehashedpassword',
'0000000000',
'ADMIN'
);

use careassist;

select * from users;