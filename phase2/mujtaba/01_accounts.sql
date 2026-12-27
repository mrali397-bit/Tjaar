-- Tjaar / accounts

CREATE TABLE Account (
    account_id INT NOT NULL,
    username VARCHAR(60) NOT NULL,
    email VARCHAR(254) NOT NULL,
    account_status VARCHAR(32) NOT NULL,
    created_at DATETIME NOT NULL,
    PRIMARY KEY (account_id),
    UNIQUE (username),
    UNIQUE (email),
    CHECK (account_status IN ('active', 'suspended', 'closed')),
    CHECK (CHAR_LENGTH(TRIM(username)) > 0),
    CHECK (CHAR_LENGTH(TRIM(email)) > 0)
) ENGINE=InnoDB;

CREATE TABLE CustomerProfile (
    customer_id INT NOT NULL,
    account_id INT NOT NULL,
    full_name VARCHAR(120) NOT NULL,
    mobile VARCHAR(24) NOT NULL,
    profile_image VARCHAR(500) NULL,
    email_verified BOOLEAN NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE (account_id),
    FOREIGN KEY (account_id) REFERENCES Account (account_id),
    CHECK (email_verified IN (0, 1))
) ENGINE=InnoDB;

CREATE TABLE StaffProfile (
    staff_id INT NOT NULL,
    account_id INT NOT NULL,
    full_name VARCHAR(120) NOT NULL,
    staff_role VARCHAR(32) NOT NULL,
    employment_status VARCHAR(32) NOT NULL,
    joined_at DATETIME NOT NULL,
    PRIMARY KEY (staff_id),
    UNIQUE (account_id),
    FOREIGN KEY (account_id) REFERENCES Account (account_id),
    CHECK (staff_role IN ('admin', 'warehouse', 'driver', 'finance')),
    CHECK (employment_status IN ('active', 'on_leave', 'inactive'))
) ENGINE=InnoDB;

CREATE TABLE ShoppingSession (
    session_id INT NOT NULL,
    account_id INT NULL,
    session_token VARCHAR(128) NOT NULL,
    status VARCHAR(32) NOT NULL,
    created_at DATETIME NOT NULL,
    expires_at DATETIME NOT NULL,
    PRIMARY KEY (session_id),
    UNIQUE (session_token),
    FOREIGN KEY (account_id) REFERENCES Account (account_id),
    CHECK (status IN ('active', 'expired', 'closed')),
    CHECK (expires_at > created_at)
) ENGINE=InnoDB;

CREATE TABLE EmailVerification (
    verification_id INT NOT NULL,
    session_id INT NOT NULL,
    email VARCHAR(254) NOT NULL,
    code_digest VARCHAR(128) NOT NULL,
    status VARCHAR(32) NOT NULL,
    expires_at DATETIME NOT NULL,
    verified_at DATETIME NULL,
    PRIMARY KEY (verification_id),
    FOREIGN KEY (session_id) REFERENCES ShoppingSession (session_id),
    CHECK (status IN ('pending', 'verified', 'expired')),
    CHECK ((status = 'verified') = (verified_at IS NOT NULL)),
    CHECK (verified_at <= expires_at)
) ENGINE=InnoDB;

CREATE TABLE ShoppingCart (
    cart_id INT NOT NULL,
    session_id INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    PRIMARY KEY (cart_id),
    FOREIGN KEY (session_id) REFERENCES ShoppingSession (session_id),
    CHECK (status IN ('open', 'converted', 'abandoned')),
    CHECK (updated_at >= created_at)
) ENGINE=InnoDB;

CREATE TABLE Wishlist (
    wishlist_id INT NOT NULL,
    session_id INT NOT NULL,
    created_at DATETIME NOT NULL,
    PRIMARY KEY (wishlist_id),
    UNIQUE (session_id),
    FOREIGN KEY (session_id) REFERENCES ShoppingSession (session_id)
) ENGINE=InnoDB;

CREATE TABLE Category (
    category_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    PRIMARY KEY (category_id),
    UNIQUE (name)
) ENGINE=InnoDB;
