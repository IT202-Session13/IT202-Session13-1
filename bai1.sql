DROP TRIGGER IF EXISTS prevent_past_appointments;

DELIMITER //

CREATE TRIGGER prevent_past_appointments
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Khong the doi lich kham ve qua khu';
    END IF;
END //

DELIMITER ;