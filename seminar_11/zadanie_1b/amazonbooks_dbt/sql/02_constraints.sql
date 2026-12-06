BEGIN;

-- ==========================================
-- PRIMARY KEYS
-- ==========================================

ALTER TABLE dbt_gold.dim_author
    ADD CONSTRAINT pk_dim_author
    PRIMARY KEY (author_id);

ALTER TABLE dbt_gold.dim_publisher
    ADD CONSTRAINT pk_dim_publisher
    PRIMARY KEY (publisher_id);

ALTER TABLE dbt_gold.dim_occupation
    ADD CONSTRAINT pk_dim_occupation
    PRIMARY KEY (occupation_id);

ALTER TABLE dbt_gold.dim_education
    ADD CONSTRAINT pk_dim_education
    PRIMARY KEY (education_id);

ALTER TABLE dbt_gold.dim_year
    ADD CONSTRAINT pk_dim_year
    PRIMARY KEY (year_id);

ALTER TABLE dbt_gold.dim_month
    ADD CONSTRAINT pk_dim_month
    PRIMARY KEY (month_id);

ALTER TABLE dbt_gold.dim_date
    ADD CONSTRAINT pk_dim_date
    PRIMARY KEY (date_id);

ALTER TABLE dbt_gold.dim_book
    ADD CONSTRAINT pk_dim_book
    PRIMARY KEY (book_id);

ALTER TABLE dbt_gold.dim_user
    ADD CONSTRAINT pk_dim_user
    PRIMARY KEY (user_key);

ALTER TABLE dbt_gold.fact_ratings
    ADD CONSTRAINT pk_fact_ratings
    PRIMARY KEY (rating_id);


-- ==========================================
-- UNIQUE CONSTRAINTS
-- ==========================================

ALTER TABLE dbt_gold.dim_book
    ADD CONSTRAINT uq_dim_book_isbn
    UNIQUE (isbn);

ALTER TABLE dbt_gold.dim_date
    ADD CONSTRAINT uq_dim_date_full_date
    UNIQUE (full_date);


-- ==========================================
-- FOREIGN KEYS - BOOK DIMENSION
-- ==========================================

ALTER TABLE dbt_gold.dim_book
    ADD CONSTRAINT fk_book_author
    FOREIGN KEY (author_id)
    REFERENCES dbt_gold.dim_author (author_id);

ALTER TABLE dbt_gold.dim_book
    ADD CONSTRAINT fk_book_publisher
    FOREIGN KEY (publisher_id)
    REFERENCES dbt_gold.dim_publisher (publisher_id);


-- ==========================================
-- FOREIGN KEYS - USER DIMENSION
-- ==========================================

ALTER TABLE dbt_gold.dim_user
    ADD CONSTRAINT fk_user_occupation
    FOREIGN KEY (occupation_id)
    REFERENCES dbt_gold.dim_occupation (occupation_id);

ALTER TABLE dbt_gold.dim_user
    ADD CONSTRAINT fk_user_education
    FOREIGN KEY (education_id)
    REFERENCES dbt_gold.dim_education (education_id);


-- ==========================================
-- FOREIGN KEYS - DATE HIERARCHY
-- ==========================================

ALTER TABLE dbt_gold.dim_month
    ADD CONSTRAINT fk_month_year
    FOREIGN KEY (year_id)
    REFERENCES dbt_gold.dim_year (year_id);

ALTER TABLE dbt_gold.dim_date
    ADD CONSTRAINT fk_date_month
    FOREIGN KEY (month_id)
    REFERENCES dbt_gold.dim_month (month_id);


-- ==========================================
-- FOREIGN KEYS - FACT TABLE
-- ==========================================

ALTER TABLE dbt_gold.fact_ratings
    ADD CONSTRAINT fk_ratings_book
    FOREIGN KEY (book_id)
    REFERENCES dbt_gold.dim_book (book_id);

ALTER TABLE dbt_gold.fact_ratings
    ADD CONSTRAINT fk_ratings_user
    FOREIGN KEY (user_key)
    REFERENCES dbt_gold.dim_user (user_key);

ALTER TABLE dbt_gold.fact_ratings
    ADD CONSTRAINT fk_ratings_date
    FOREIGN KEY (date_id)
    REFERENCES dbt_gold.dim_date (date_id);


-- ==========================================
-- REQUIRED FACT FOREIGN KEYS
-- ==========================================

ALTER TABLE dbt_gold.fact_ratings
    ALTER COLUMN book_id SET NOT NULL,
    ALTER COLUMN user_key SET NOT NULL,
    ALTER COLUMN date_id SET NOT NULL;


-- ==========================================
-- CHECK CONSTRAINT
-- ==========================================

ALTER TABLE dbt_gold.fact_ratings
    ADD CONSTRAINT chk_rating_value
    CHECK (rating IN (1, 2, 3, 4, 5));

ALTER TABLE dbt_gold.fact_ratings
    ALTER COLUMN rating SET NOT NULL;

COMMIT;