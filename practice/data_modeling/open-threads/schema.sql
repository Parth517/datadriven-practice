CREATE TABLE users (
    user_id UUID,
    first_name VARCHAR,
    last_name VARCHAR,
    date_of_joininig DATE,
    PRIMARY KEY (user_id)
);

CREATE TABLE applications (
    application_id UUID,
    application_name VARCHAR,
    created_at DATE,
    PRIMARY KEY (application_id)
);

CREATE TABLE users_applications_session (
    session_id UUID,
    user_id UUID,
    application_id UUID,
    session_start_time TIMESTAMP,
    session_end_time TIMESTAMP,
    status_id INT,
    PRIMARY KEY (session_id)
);

CREATE TABLE session_status (
    session_id INT,
    session_status TEXT,
    PRIMARY KEY (session_id)
);

ALTER TABLE users_applications_session
    ADD FOREIGN KEY (user_id) REFERENCES users (user_id);

ALTER TABLE users_applications_session
    ADD FOREIGN KEY (application_id) REFERENCES applications (application_id);

ALTER TABLE users_applications_session
    ADD FOREIGN KEY (status_id) REFERENCES session_status (session_id);
