CREATE DATABASE IF NOT EXISTS bhsms;
USE bhsms;

-- System users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    role ENUM('ADMIN', 'MIDWIFE', 'BHW', 'NURSE', 'MHO', 'BNAO', 'HR', 'CLERK') NOT NULL,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Household records
CREATE TABLE households (
    household_id INT AUTO_INCREMENT PRIMARY KEY,
    household_number VARCHAR(50) NOT NULL UNIQUE,
    address TEXT NOT NULL,
    barangay VARCHAR(100) NOT NULL,
    municipality VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Resident records
CREATE TABLE residents (
    resident_id INT AUTO_INCREMENT PRIMARY KEY,
    household_id INT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    last_name VARCHAR(100) NOT NULL,
    suffix VARCHAR(20),
    sex ENUM('Male', 'Female', 'Other') NOT NULL,
    birth_date DATE NOT NULL,
    civil_status ENUM('Single', 'Married', 'Widowed', 'Separated', 'Divorced'),
    contact_number VARCHAR(20),
    address TEXT NOT NULL,
    occupation VARCHAR(100),
    emergency_contact_name VARCHAR(150),
    emergency_contact_number VARCHAR(20),
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (household_id) REFERENCES households(household_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Resident health profiles
CREATE TABLE health_profiles (
    health_profile_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL UNIQUE,
    blood_type VARCHAR(5),
    allergies TEXT,
    chronic_conditions TEXT,
    disabilities TEXT,
    previous_illnesses TEXT,
    current_medications TEXT,
    family_medical_history TEXT,
    other_health_information TEXT,
    updated_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Patient consultations
CREATE TABLE consultations (
    consultation_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    attending_user_id INT NULL,
    consultation_date DATE NOT NULL,
    consultation_time TIME,
    chief_complaint TEXT NOT NULL,
    symptoms TEXT,
    vital_signs TEXT,
    assessment TEXT,
    diagnosis TEXT,
    treatment TEXT,
    prescription TEXT,
    remarks TEXT,
    status ENUM('Pending', 'In Progress', 'Completed', 'Cancelled') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (attending_user_id) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);


CREATE DATABASE IF NOT EXISTS bhsms;
USE bhsms;

-- System users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    role ENUM('ADMIN', 'BHW', 'NURSE', 'MHO', 'BNAO', 'HR') NOT NULL,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Household records
CREATE TABLE households (
    household_id INT AUTO_INCREMENT PRIMARY KEY,
    household_number VARCHAR(50) NOT NULL UNIQUE,
    address TEXT NOT NULL,
    barangay VARCHAR(100) NOT NULL,
    municipality VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Resident records
CREATE TABLE residents (
    resident_id INT AUTO_INCREMENT PRIMARY KEY,
    household_id INT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    last_name VARCHAR(100) NOT NULL,
    suffix VARCHAR(20),
    sex ENUM('Male', 'Female', 'Other') NOT NULL,
    birth_date DATE NOT NULL,
    civil_status ENUM('Single', 'Married', 'Widowed', 'Separated', 'Divorced'),
    contact_number VARCHAR(20),
    address TEXT NOT NULL,
    occupation VARCHAR(100),
    emergency_contact_name VARCHAR(150),
    emergency_contact_number VARCHAR(20),
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (household_id) REFERENCES households(household_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Resident health profiles
CREATE TABLE health_profiles (
    health_profile_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL UNIQUE,
    blood_type VARCHAR(5),
    allergies TEXT,
    chronic_conditions TEXT,
    disabilities TEXT,
    previous_illnesses TEXT,
    current_medications TEXT,
    family_medical_history TEXT,
    other_health_information TEXT,
    updated_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Patient consultations
CREATE TABLE consultations (
    consultation_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    attending_user_id INT NULL,
    consultation_date DATE NOT NULL,
    consultation_time TIME,
    chief_complaint TEXT NOT NULL,
    symptoms TEXT,
    vital_signs TEXT,
    assessment TEXT,
    diagnosis TEXT,
    treatment TEXT,
    prescription TEXT,
    remarks TEXT,
    status ENUM('Pending', 'In Progress', 'Completed', 'Cancelled') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (attending_user_id) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Vaccination records
CREATE TABLE vaccinations (
    vaccination_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    vaccine_name VARCHAR(150) NOT NULL,
    dose_number VARCHAR(50),
    vaccination_date DATE NOT NULL,
    next_dose_date DATE,
    administered_by INT NULL,
    batch_number VARCHAR(100),
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (administered_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Pregnancy records
CREATE TABLE pregnancies (
    pregnancy_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    pregnancy_number INT DEFAULT 1,
    last_menstrual_period DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    pregnancy_status ENUM('Ongoing', 'Delivered', 'Miscarriage', 'Aborted', 'Other') DEFAULT 'Ongoing',
    delivery_location VARCHAR(200),
    delivery_method VARCHAR(100),
    complications TEXT,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Prenatal visits
CREATE TABLE prenatal_visits (
    prenatal_visit_id INT AUTO_INCREMENT PRIMARY KEY,
    pregnancy_id INT NOT NULL,
    attending_user_id INT NULL,
    visit_date DATE NOT NULL,
    pregnancy_age VARCHAR(50),
    weight DECIMAL(5,2),
    blood_pressure VARCHAR(20),
    temperature DECIMAL(4,1),
    fetal_heart_rate VARCHAR(20),
    fundal_height VARCHAR(20),
    findings TEXT,
    recommendations TEXT,
    supplements_given TEXT,
    next_visit_date DATE,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (pregnancy_id) REFERENCES pregnancies(pregnancy_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (attending_user_id) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Child health records
CREATE TABLE child_health_records (
    child_record_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    weight DECIMAL(5,2),
    height DECIMAL(5,2),
    temperature DECIMAL(4,1),
    nutritional_status VARCHAR(100),
    developmental_status TEXT,
    immunization_status VARCHAR(100),
    health_assessment TEXT,
    recorded_by INT NULL,
    record_date DATE NOT NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Health visits and follow-ups
CREATE TABLE health_visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    assigned_user_id INT NULL,
    visit_type ENUM('Clinic Visit', 'Home Visit', 'Follow-up', 'Community Visit') NOT NULL,
    visit_date DATE NOT NULL,
    purpose TEXT,
    findings TEXT,
    action_taken TEXT,
    next_follow_up_date DATE,
    remarks TEXT,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Completed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (assigned_user_id) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Follow-up records
CREATE TABLE follow_ups (
    follow_up_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    related_consultation_id INT NULL,
    follow_up_date DATE NOT NULL,
    follow_up_method ENUM('Phone Call', 'Text Message', 'Home Visit', 'Clinic Visit', 'Other') NOT NULL,
    purpose TEXT,
    outcome TEXT,
    next_follow_up_date DATE,
    remarks TEXT,
    handled_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (related_consultation_id) REFERENCES consultations(consultation_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (handled_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Medicine inventory
CREATE TABLE medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(150) NOT NULL,
    generic_name VARCHAR(150),
    dosage VARCHAR(100),
    unit VARCHAR(50) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT DEFAULT 0,
    expiration_date DATE,
    batch_number VARCHAR(100),
    status ENUM('Available', 'Low Stock', 'Out of Stock', 'Expired') DEFAULT 'Available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Medicine transactions
CREATE TABLE medicine_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_id INT NOT NULL,
    transaction_type ENUM('Stock In', 'Dispensed', 'Adjustment', 'Expired', 'Damaged') NOT NULL,
    quantity INT NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    reference_number VARCHAR(100),
    recipient_name VARCHAR(150),
    purpose TEXT,
    remarks TEXT,
    recorded_by INT NULL,
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Appointment requests
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NULL,
    requester_name VARCHAR(150) NOT NULL,
    contact_number VARCHAR(20) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NULL,
    purpose VARCHAR(255) NOT NULL,
    status ENUM('Pending', 'Approved', 'Rescheduled', 'Completed', 'Cancelled', 'Rejected') DEFAULT 'Pending',
    notes TEXT,
    processed_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (processed_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Daily service records
CREATE TABLE daily_service_records (
    service_record_id INT AUTO_INCREMENT PRIMARY KEY,
    service_date DATE NOT NULL,
    service_type VARCHAR(150) NOT NULL,
    resident_id INT NULL,
    patient_count INT DEFAULT 1,
    description TEXT,
    remarks TEXT,
    recorded_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents(resident_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Health reports
CREATE TABLE health_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    report_type VARCHAR(150) NOT NULL,
    report_period_start DATE NOT NULL,
    report_period_end DATE NOT NULL,
    generated_by INT NULL,
    report_data LONGTEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (generated_by) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Activity logs
CREATE TABLE activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100),
    record_id INT,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);