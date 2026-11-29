--1. Bảng PERSON (6 người: 3 nhân viên, 2 khách hàng, 1 người vừa là nhân viên vừa là khách hàng)
INSERT INTO person (PersonId, FullName, Gender, BirthDay, PhoneNumber) VALUES
('P01', N'Nguyễn Minh Anh', N'Nữ', '1998-04-15', '0901234567'),
('P02', N'Trần Hoàng Nam', N'Nam', '1996-09-22', '0902345678'),
('P03', N'Lê Thu Thảo', N'Nữ', '2001-11-10', '0903456789'), -- Nhân viên kiêm Khách hàng
('P04', N'Phạm Gia Huy', N'Nam', '2003-02-18', '0904567890'),
('P05', N'Võ Khánh Linh', N'Nữ', '2002-07-30', '0905678901'),
('P06', N'Đặng Quốc Bảo', N'Nam', '2004-12-05', '0906789012');
GO

-- 2. Bảng FRAME (5 khung ảnh: 2 khung cơ bản, 3 khung Collab)
INSERT INTO frame (FrameId, FrameName, Price) VALUES
('F01', N'Classic White 4-Cut', 70000),
('F02', N'Retro Black Strip', 70000),
('F03', N'Sanrio Kuromi Edition', 100000),
('F04', N'Jujutsu Kaisen Special', 100000),
('F05', N'Conan Movie 2025', 90000);
GO

-- 3. Bảng WORK_SHIFT (3 ca làm việc trong ngày)
INSERT INTO work_shift (ShiftId, StartTime, EndTime) VALUES
('SH01', '08:00:00', '13:00:00'), -- Ca Sáng
('SH02', '13:00:00', '18:00:00'), -- Ca Chiều
('SH03', '18:00:00', '23:00:00'); -- Ca Tối
GO

--4. Bảng EMPLOYEE (P01, P02 làm Quản lý; P03 làm Nhân viên vận hành)
INSERT INTO employee (EmployeeId, Salary) VALUES
('P01', 2000000),
('P02', 1450000),
('P03', 1000000);
GO

--5. Bảng CUSTOMER (P03 là nhân viên cũng đi chụp; P04, P05 điểm cao; P06 khách mới)
INSERT INTO customer (CustomerId, RewardsPoint) VALUES
('P03', 10),
('P04', 32), -- Khách hàng thân thiết điểm cao
('P05', 44), -- Khách hàng thân thiết điểm cao
('P06', 7);
GO

--6. Bảng BASIC_FRAME (Chuyên biệt hóa từ F01, F02)
INSERT INTO basic_frame (FrameId, PrimaryColor) VALUES
('F01', N'Trắng kem'),
('F02', N'Đen nhám');
GO

--7. Bảng COLLAB_FRAME (Chuyên biệt hóa từ F03, F04, F05)
INSERT INTO collab_frame (FrameID, IPName, StartDate, EndDate) VALUES
('F03', N'Sanrio Japan', '2026-06-01', '2027-06-01'),      -- Còn hạn bản quyền
('F04', N'TOHO Animation', '2026-09-15', '2027-03-15'),    -- Còn hạn bản quyền
('F05', N'TMS Entertainment', '2025-05-01', '2026-05-01'); -- Đã hết hạn bản quyền (để test lọc Câu 4)
GO

--8. Bảng STORE (2 cửa hàng do P01 và P02 quản lý)
INSERT INTO store (StoreId, StoreName, Address, ManagerId) VALUES
('S01', N'Photoism Nguyễn Huệ', N'125 Nguyễn Huệ, Quận 1, TP.HCM', 'P01'),
('S02', N'Photoism Thủ Đức', N'240 Võ Văn Ngân, TP. Thủ Đức, TP.HCM', 'P02');
GO

--9. Bảng WORKS (Lịch làm việc nhân viên)
INSERT INTO works (EmployeeId, ShiftId, WorkDate) VALUES
('P01', 'SH01', '2026-11-18'),
('P03', 'SH02', '2026-11-18'),
('P03', 'SH03', '2026-11-18'),
('P02', 'SH02', '2026-11-18'),
('P01', 'SH01', '2026-11-19');
GO



--10. Bảng BOOTH (4 buồng chụp với đa dạng trạng thái)
INSERT INTO booth (BoothId, StoreId, BackGroundColor, Status) VALUES
('B01', 'S01', N'Xanh Pastel', N'Hoạt động'),
('B02', 'S01', N'Hồng Phấn', N'Đang bảo trì'),
('B03', 'S02', N'Xám Xi Măng', N'Hoạt động'),
('B04', 'S02', N'Vàng Bơ', N'Hỏng đèn flash');
GO


--11. Bảng PHOTO_SESSION (5 buổi chụp ở cả 2 cửa hàng)
INSERT INTO photo_session (SessionId, SessionTime, Price, CustomerId, EmployeeId, ShiftId, BoothId, PointUsed) VALUES
('SS01', '2026-11-15 10:15:00', 170000, 'P04', 'P01', 'SH01', 'B01', 20), -- P04 chụp lần 1 tại S01
('SS02', '2026-11-17 15:30:00', 200000, 'P04', 'P03', 'SH02', 'B01', 0),  -- P04 chụp lần 2 tại S01
('SS03', '2026-11-18 14:20:00', 100000, 'P05', 'P02', 'SH02', 'B03', 0), -- P05 chụp tại S02
('SS04', '2026-11-18 19:45:00', 140000, 'P03', 'P03', 'SH03', 'B01', 10), -- P03 (nhân viên) đi chụp
('SS05', '2026-11-18 16:10:00', 100000, 'P06', 'P02', 'SH02', 'B03', 0);  -- P06 chụp tại S02
GO

--12. Bảng ABOUT (Số lượng bản in từng khung)
INSERT INTO about (SessionId, FrameId, NumberPrint) VALUES
('SS01', 'F01', 2),
('SS01', 'F03', 4), -- Khung Kuromi in 4 tấm
('SS02', 'F03', 6), -- Khung Kuromi in thêm 6 tấm -> Tổng 10 tấm (Top 1)
('SS03', 'F04', 2),
('SS04', 'F02', 4),
('SS05', 'F03', 2); -- Khung Kuromi in thêm 2 tấm -> Tổng 12 tấm
GO

--13. Bảng FILE_DIGITAL (Link ảnh & video timelapse từng phiên)
INSERT INTO file_digital (SessionId, FileNumber, FileType, FileSize, LinkDownload) VALUES
('SS01', 'FILE01', 'JPG', '4.2 MB', 'https://cdn.photobooth.vn/ss01/photo_full.jpg'),
('SS01', 'FILE02', 'MP4', '18.5 MB', 'https://cdn.photobooth.vn/ss01/timelapse.mp4'),
('SS02', 'FILE01', 'JPG', '4.8 MB', 'https://cdn.photobooth.vn/ss02/photo_full.jpg'),
('SS02', 'FILE02', 'PNG', '6.1 MB', 'https://cdn.photobooth.vn/ss02/original_cut.png'),
('SS02', 'FILE03', 'MP4', '21.0 MB', 'https://cdn.photobooth.vn/ss02/timelapse.mp4'),
('SS03', 'FILE01', 'JPG', '3.9 MB', 'https://cdn.photobooth.vn/ss03/photo_full.jpg'),
('SS04', 'FILE01', 'MP4', '15.2 MB', 'https://cdn.photobooth.vn/ss04/timelapse.mp4'),
('SS05', 'FILE01', 'JPG', '4.1 MB', 'https://cdn.photobooth.vn/ss05/photo_full.jpg');
GO
