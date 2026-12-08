CREATE TABLE Support_tickets (
    ticket_id UUID,
    assigned_to VARCHAR,
    priorty VARCHAR,
    arrived_at TIMESTAMP,
    resolved_at TIMESTAMP,
    status_id INT,
    user_id UUID,
    PRIMARY KEY (ticket_id)
);

CREATE TABLE ticket_status (
    status_id INT,
    status_name VARCHAR,
    PRIMARY KEY (status_id)
);

CREATE TABLE users (
    user_id UUID,
    first_name TEXT,
    last_name TEXT,
    date_of_joining DATE,
    PRIMARY KEY (user_id)
);

CREATE TABLE ticket_history (
    ticket_id UUID,
    current_status TEXT,
    status_changed_at TIMESTAMP
);

ALTER TABLE Support_tickets
    ADD FOREIGN KEY (status_id) REFERENCES ticket_status (status_id);

ALTER TABLE Support_tickets
    ADD FOREIGN KEY (user_id) REFERENCES users (user_id);

ALTER TABLE ticket_history
    ADD FOREIGN KEY (ticket_id) REFERENCES Support_tickets (ticket_id);
