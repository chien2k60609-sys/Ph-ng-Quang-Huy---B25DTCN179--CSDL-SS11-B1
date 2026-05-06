
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE current_status VARCHAR(20);

    -- Lấy trạng thái hiện tại
    SELECT status INTO current_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    -- Không tồn tại
    IF current_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment không tồn tại';

    -- Chỉ cho phép hủy khi Pending
    ELSEIF current_status <> 'Pending' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Chỉ được hủy lịch ở trạng thái Pending';

    -- Hợp lệ → cho hủy
    ELSE
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
    END IF;

END //

DELIMITER ;