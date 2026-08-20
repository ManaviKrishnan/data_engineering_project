-- ============================================================
-- MARKETING DATABASE
-- CREATE TABLE SCRIPT
-- ============================================================


-- ============================================================
-- 1. segment
-- ============================================================

CREATE TABLE segment (
    segment_id CHAR(3) PRIMARY KEY,
    segment_name VARCHAR(50) NOT NULL,
    segment_description VARCHAR(150),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_segment_id
        CHECK (segment_id REGEXP '^[A-Z]{3}$')
);


-- ============================================================
-- 2. customer
-- ============================================================

CREATE TABLE customer (
    cgid VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    organisation_name VARCHAR(200),
    date_of_birth DATE NOT NULL,
    contact_no VARCHAR(10) NOT NULL,
    segment_id CHAR(3) NOT NULL,
    foreign_applicant TINYINT NOT NULL DEFAULT 0,
    nab_staff TINYINT NOT NULL DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_cgid
        CHECK (cgid REGEXP '^[0-9]{10}$'),

    CONSTRAINT chk_contact_no
        CHECK (contact_no REGEXP '^[0-9]{10}$'),

    CONSTRAINT chk_foreign_applicant
        CHECK (foreign_applicant IN (0, 1)),

    CONSTRAINT chk_nab_staff
        CHECK (nab_staff IN (0, 1)),

    CONSTRAINT fk_customer_segment
        FOREIGN KEY (segment_id)
        REFERENCES segment(segment_id)
);


-- ============================================================
-- 3. customer_address
-- ============================================================

CREATE TABLE customer_address (
    customer_address_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    address_line_1 VARCHAR(150) NOT NULL,
    address_line_2 VARCHAR(150),
    suburb VARCHAR(100) NOT NULL,
    state VARCHAR(50) NOT NULL,
    postcode VARCHAR(10) NOT NULL,
    country VARCHAR(50) NOT NULL DEFAULT 'Australia',
    is_primary TINYINT NOT NULL DEFAULT 1,
    effective_from DATE NOT NULL,
    effective_to DATE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_customer_address_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT chk_address_type
        CHECK (address_type IN ('HOME', 'MAILING', 'OTHER')),

    CONSTRAINT chk_is_primary
        CHECK (is_primary IN (0, 1)),

    CONSTRAINT chk_effective_dates
        CHECK (
            effective_to IS NULL
            OR effective_to >= effective_from
        )
);


-- ============================================================
-- 4. product
-- ============================================================

CREATE TABLE product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(10) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    product_category VARCHAR(50) NOT NULL,
    product_type VARCHAR(50) NOT NULL,
    product_description VARCHAR(250),
    active_flag TINYINT NOT NULL DEFAULT 1,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_product_active
        CHECK (active_flag IN (0, 1))
);


-- ============================================================
-- 5. customer_product
-- ============================================================

CREATE TABLE customer_product (
    customer_product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    product_id INT NOT NULL,
    account_reference VARCHAR(20) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_customer_product_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_customer_product_product
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),

    CONSTRAINT chk_customer_product_status
        CHECK (status IN ('ACTIVE', 'CLOSED', 'SUSPENDED')),

    CONSTRAINT chk_customer_product_dates
        CHECK (
            end_date IS NULL
            OR end_date >= start_date
        )
);


-- ============================================================
-- 6. campaign_type
-- ============================================================

CREATE TABLE campaign_type (
    campaign_type_id CHAR(3) PRIMARY KEY,
    campaign_type_name VARCHAR(50) NOT NULL UNIQUE,
    campaign_type_description VARCHAR(150),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_campaign_type_id
        CHECK (campaign_type_id REGEXP '^[A-Z]{3}$')
);


-- ============================================================
-- 7. campaign
-- ============================================================

CREATE TABLE campaign (
    campaign_id INT AUTO_INCREMENT PRIMARY KEY,
    campaign_code VARCHAR(20) NOT NULL UNIQUE,
    campaign_name VARCHAR(100) NOT NULL,
    campaign_type_id CHAR(3) NOT NULL,
    campaign_description VARCHAR(250),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_campaign_type
        FOREIGN KEY (campaign_type_id)
        REFERENCES campaign_type(campaign_type_id),

    CONSTRAINT chk_campaign_status
        CHECK (
            status IN (
                'PLANNED',
                'ACTIVE',
                'PAUSED',
                'COMPLETED',
                'CANCELLED'
            )
        ),

    CONSTRAINT chk_campaign_dates
        CHECK (end_date >= start_date)
);


-- ============================================================
-- 8. campaign_product
-- ============================================================

CREATE TABLE campaign_product (
    campaign_product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    campaign_id INT NOT NULL,
    product_id INT NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_campaign_product_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT fk_campaign_product_product
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),

    CONSTRAINT uq_campaign_product
        UNIQUE (campaign_id, product_id)
);


-- ============================================================
-- 9. campaign_audience
-- ============================================================

CREATE TABLE campaign_audience (
    campaign_audience_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    campaign_id INT NOT NULL,
    cgid VARCHAR(10) NOT NULL,
    audience_status VARCHAR(20) NOT NULL,
    selection_date DATE NOT NULL,
    exclusion_flag TINYINT NOT NULL DEFAULT 0,
    exclusion_reason VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_campaign_audience_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT fk_campaign_audience_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT chk_audience_status
        CHECK (audience_status IN ('SELECTED', 'EXCLUDED')),

    CONSTRAINT chk_exclusion_flag
        CHECK (exclusion_flag IN (0, 1))
);


-- ============================================================
-- 10. communication_channel
-- ============================================================

CREATE TABLE communication_channel (
    channel_id INT PRIMARY KEY,
    channel_code VARCHAR(10) NOT NULL UNIQUE,
    channel_name VARCHAR(50) NOT NULL,
    channel_description VARCHAR(150),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- 11. communication_template
-- ============================================================

CREATE TABLE communication_template (
    template_id INT PRIMARY KEY,
    template_name VARCHAR(100) NOT NULL,
    channel_id INT NOT NULL,
    subject VARCHAR(200),
    template_content VARCHAR(500),
    version INT NOT NULL DEFAULT 1,
    active_flag TINYINT NOT NULL DEFAULT 1,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_template_channel
        FOREIGN KEY (channel_id)
        REFERENCES communication_channel(channel_id),

    CONSTRAINT chk_template_active
        CHECK (active_flag IN (0, 1))
);


-- ============================================================
-- 12. communication_delivery
-- ============================================================

CREATE TABLE communication_delivery (
    delivery_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    campaign_id INT NOT NULL,
    cgid VARCHAR(10) NOT NULL,
    template_id INT NOT NULL,
    channel_id INT NOT NULL,
    scheduled_date TIMESTAMP NOT NULL,
    sent_date TIMESTAMP NOT NULL,
    delivery_status VARCHAR(20) NOT NULL,
    failure_reason VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_delivery_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT fk_delivery_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_delivery_template
        FOREIGN KEY (template_id)
        REFERENCES communication_template(template_id),

    CONSTRAINT fk_delivery_channel
        FOREIGN KEY (channel_id)
        REFERENCES communication_channel(channel_id),

    CONSTRAINT chk_delivery_status
        CHECK (
            delivery_status IN (
                'SENT',
                'DELIVERED',
                'FAILED',
                'BOUNCED'
            )
        )
);


-- ============================================================
-- 13. interaction
-- ============================================================

CREATE TABLE interaction (
    interaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    delivery_id BIGINT NOT NULL,
    cgid VARCHAR(10) NOT NULL,
    interaction_type VARCHAR(30) NOT NULL,
    interaction_date TIMESTAMP NOT NULL,
    interaction_channel INT NOT NULL,
    interaction_value DECIMAL(12,2),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_interaction_delivery
        FOREIGN KEY (delivery_id)
        REFERENCES communication_delivery(delivery_id),

    CONSTRAINT fk_interaction_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_interaction_channel
        FOREIGN KEY (interaction_channel)
        REFERENCES communication_channel(channel_id)
);


-- ============================================================
-- 14. response
-- ============================================================

CREATE TABLE response (
    response_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    campaign_id INT NOT NULL,
    cgid VARCHAR(10) NOT NULL,
    delivery_id BIGINT NOT NULL,
    response_type VARCHAR(30) NOT NULL,
    response_date TIMESTAMP NOT NULL,
    response_value DECIMAL(12,2),
    response_status VARCHAR(20) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_response_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT fk_response_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_response_delivery
        FOREIGN KEY (delivery_id)
        REFERENCES communication_delivery(delivery_id)
);


-- ============================================================
-- 15. consent
-- ============================================================

CREATE TABLE consent (
    consent_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    channel_id INT NOT NULL,
    consent_type VARCHAR(30) NOT NULL,
    consent_status VARCHAR(20) NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,
    source VARCHAR(50),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_consent_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_consent_channel
        FOREIGN KEY (channel_id)
        REFERENCES communication_channel(channel_id),

    CONSTRAINT chk_consent_status
        CHECK (consent_status IN ('CONSENTED', 'OPTED_OUT')),

    CONSTRAINT chk_consent_dates
        CHECK (
            effective_to IS NULL
            OR effective_to >= effective_from
        )
);


-- ============================================================
-- 16. preference
-- ============================================================

CREATE TABLE preference (
    preference_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    preference_type VARCHAR(50) NOT NULL,
    preference_value VARCHAR(50) NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_preference_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT chk_preference_dates
        CHECK (
            effective_to IS NULL
            OR effective_to >= effective_from
        )
);


-- ============================================================
-- 17. transaction
-- ============================================================

CREATE TABLE transaction (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    transaction_amount DECIMAL(15,2) NOT NULL,
    currency CHAR(3) NOT NULL DEFAULT 'AUD',
    channel VARCHAR(30),
    status VARCHAR(20) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT chk_transaction_status
        CHECK (
            status IN (
                'COMPLETED',
                'REVERSED',
                'PENDING'
            )
        ),

    CONSTRAINT chk_transaction_amount
        CHECK (transaction_amount >= 0)
);


-- ============================================================
-- 18. transaction_product
-- ============================================================

CREATE TABLE transaction_product (
    transaction_product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_amount DECIMAL(15,2) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_product_transaction
        FOREIGN KEY (transaction_id)
        REFERENCES transaction(transaction_id),

    CONSTRAINT fk_transaction_product_product
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),

    CONSTRAINT chk_transaction_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_transaction_unit_amount
        CHECK (unit_amount >= 0)
);


-- ============================================================
-- 19. experiment
-- ============================================================

CREATE TABLE experiment (
    experiment_id INT PRIMARY KEY,
    experiment_name VARCHAR(100) NOT NULL,
    campaign_id INT NOT NULL,
    hypothesis VARCHAR(250),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_experiment_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT chk_experiment_status
        CHECK (
            status IN (
                'PLANNED',
                'ACTIVE',
                'COMPLETED',
                'CANCELLED'
            )
        ),

    CONSTRAINT chk_experiment_dates
        CHECK (end_date >= start_date)
);


-- ============================================================
-- 20. experiment_assignment
-- ============================================================

CREATE TABLE experiment_assignment (
    assignment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    experiment_id INT NOT NULL,
    cgid VARCHAR(10) NOT NULL,
    variant VARCHAR(20) NOT NULL,
    assignment_date TIMESTAMP NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_assignment_experiment
        FOREIGN KEY (experiment_id)
        REFERENCES experiment(experiment_id),

    CONSTRAINT fk_assignment_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT uq_experiment_customer
        UNIQUE (experiment_id, cgid)
);


-- ============================================================
-- 21. marketing_event
-- ============================================================

CREATE TABLE marketing_event (
    event_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cgid VARCHAR(10) NOT NULL,
    campaign_id INT NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    event_timestamp TIMESTAMP NOT NULL,
    channel_id INT,
    event_value DECIMAL(15,2),
    source_system VARCHAR(50),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_marketing_event_customer
        FOREIGN KEY (cgid)
        REFERENCES customer(cgid),

    CONSTRAINT fk_marketing_event_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaign(campaign_id),

    CONSTRAINT fk_marketing_event_channel
        FOREIGN KEY (channel_id)
        REFERENCES communication_channel(channel_id)
);