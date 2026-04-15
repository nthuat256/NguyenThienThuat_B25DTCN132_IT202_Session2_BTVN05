-- Rủi ro 1: User có nhiều ví
-- Chặn bằng: UNIQUE (user_id)
-- Rủi ro 2: Số dư âm
-- Chặn bằng: `CHECK (balance >= 0)
-- Rủi ro 3: Giao dịch âm hoặc bằng 0
-- user cố tình hack logic (nạp -100 = rút tiền)
-- Chặn bằng: CHECK (amount > 0)
-- Rủi ro 4: Giao dịch không rõ loại
-- không biết là nạp/rút/thanh toán
-- Chặn bằng: CHECK (type IN (...))
-- Rủi ro 5: Transaction không thuộc ví nào
-- Chặn bằng: FOREIGN KEY
CREATE TABLE wallets (
    wallet_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE (user_id),
    
    CHECK (balance >= 0)
);
CREATE TABLE transactions (
    transaction_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    wallet_id BIGINT NOT NULL,
    
    type VARCHAR(20) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (wallet_id) REFERENCES wallets(wallet_id),
    
    CHECK (amount > 0),
    
    CHECK (type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    
    CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED'))
);