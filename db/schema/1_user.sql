CREATE TABLE transport_user (
    user_id SERIAL PRIMARY KEY,
    email TEXT NOT NULL,
    display_name TEXT NOT NULL,
    hashed_password TEXT NOT NULL,
    is_active BOOLEAN NOT NULL,
    is_superuser BOOLEAN NOT NULL,
    is_verified BOOLEAN NOT NULL,
    last_verify_request TIMESTAMP WITH TIME ZONE
);

CREATE TABLE transport_user_train_leg (
    transport_user_train_leg_id SERIAL PRIMARY KEY,
    transport_user_id INTEGER NOT NULL,
    train_leg_id INTEGER NOT NULL,
    FOREIGN KEY (transport_user_id) REFERENCES transport_user(user_id),
    FOREIGN KEY (train_leg_id) REFERENCES train_leg(leg_id),
    UNIQUE (transport_user_id, train_leg_id)
);