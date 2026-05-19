-- Gọi procedure để tái hiện lỗi
call CancelAppointment(105);

-- Lịch 105 đang là Completed nhưng vẫn bị hủy.
-- Do procedure cũ không kiểm tra status trước khi update.

-- Xóa procedure cũ
drop procedure if exists CancelAppointment;

delimiter //

-- Tạo lại procedure mới
create procedure CancelAppointment(in p_appointment_id int)
begin
    update Appointments
    set status = 'Cancelled'
    where appointment_id = p_appointment_id
    and status = 'Pending';
end //

delimiter ;