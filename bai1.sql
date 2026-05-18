DROP TRIGGER IF EXISTS trigger_before_appointments;

DELIMITER //

CREATE TRIGGER trigger_before_appointments
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Khong the doi lich kham ve qua khu';
    END IF;
END //

DELIMITER ;