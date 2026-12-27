-- Tjaar / audit

CREATE TABLE AuditLog (
    event_id INT NOT NULL,
    account_id INT NULL,
    entity_type VARCHAR(64) NOT NULL,
    entity_identifier INT NOT NULL,
    action VARCHAR(64) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    occurred_at DATETIME NOT NULL,
    PRIMARY KEY (event_id),
    FOREIGN KEY (account_id) REFERENCES Account (account_id)
) ENGINE=InnoDB;

CREATE TABLE AuditStateValue (
    event_id INT NOT NULL,
    state_side VARCHAR(32) NOT NULL,
    field_name VARCHAR(100) NOT NULL,
    field_value TEXT NULL,
    PRIMARY KEY (event_id, state_side, field_name),
    FOREIGN KEY (event_id) REFERENCES AuditLog (event_id),
    CHECK (state_side IN ('before', 'after'))
) ENGINE=InnoDB;
