-- Thêm cột cho hạn mức tối thiểu đơn hàng và hạn mức tối đa cho coupon percent
ALTER TABLE coupons
ADD COLUMN min_order_value DECIMAL(12, 2) NULL AFTER value,
ADD COLUMN max_discount_value DECIMAL(12, 2) NULL AFTER min_order_value;