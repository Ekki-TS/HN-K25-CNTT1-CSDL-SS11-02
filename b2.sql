DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT,
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        SET p_ThongBao = 'Them san pham thanh cong';
    ELSE
        SET p_ThongBao = 'Them san pham that bai';
    END IF;
END //
DELIMITER ;

SET @noti = "";
CALL AddInventory(10, 10, @noti);
SELECT @noti;