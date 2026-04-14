-- MySQL dump for Little Lemon Schema and Procedures
CREATE DATABASE IF NOT EXISTS little_lemon;
USE little_lemon;

-- Table structure for table `Bookings`
DROP TABLE IF EXISTS `Bookings`;
CREATE TABLE `Bookings` (
  `BookingID` INT NOT NULL AUTO_INCREMENT,
  `TableNo` INT DEFAULT NULL,
  `GuestFirstName` VARCHAR(100) NOT NULL,
  `GuestLastName` VARCHAR(100) NOT NULL,
  `BookingDate` DATE NOT NULL,
  `EmployeeID` INT DEFAULT NULL,
  PRIMARY KEY (`BookingID`)
);

-- Table structure for table `Orders`
DROP TABLE IF EXISTS `Orders`;
CREATE TABLE `Orders` (
  `OrderID` INT NOT NULL AUTO_INCREMENT,
  `TableNo` INT DEFAULT NULL,
  `MenuID` INT DEFAULT NULL,
  `BookingID` INT DEFAULT NULL,
  `BillAmount` int DEFAULT NULL,
  `Quantity` INT DEFAULT NULL,
  PRIMARY KEY (`OrderID`)
);

-- Dump data
INSERT INTO `Bookings` VALUES 
(1, 1, 'Anna', 'Iversen', '2022-10-10', 1),
(2, 2, 'Joakim', 'Iversen', '2022-10-10', 1),
(3, 3, 'Vanessa', 'McCarthy', '2022-10-11', 3),
(4, 4, 'Marcos', 'Romero', '2022-10-11', 4),
(5, 5, 'Hiroki', 'Yamane', '2022-10-12', 2),
(6, 6, 'Diana', 'Pinto', '2022-10-13', 5);

INSERT INTO `Orders` VALUES 
(1, 1, 1, 1, 86, 2),
(2, 2, 2, 2, 37, 1),
(3, 3, 3, 3, 37, 1),
(4, 4, 4, 4, 40, 1),
(5, 5, 1, 5, 43, 1),
(6, 6, 2, 6, 37, 1);

-- Stored Procedures

DELIMITER //

DROP PROCEDURE IF EXISTS GetMaxQuantity //
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS `Max Quantity in Order` FROM Orders;
END //

DROP PROCEDURE IF EXISTS ManageBooking //
CREATE PROCEDURE ManageBooking(IN inputDate DATE, IN table_no INT)
BEGIN
    DECLARE status VARCHAR(50);
    SELECT COUNT(*) INTO status FROM Bookings WHERE BookingDate = inputDate AND TableNo = table_no;
    
    IF status > 0 THEN
        SELECT CONCAT('Table ', table_no, ' is already booked') AS 'Booking status';
    ELSE
        SELECT CONCAT('Table ', table_no, ' is available') AS 'Booking status';
    END IF;
END //

DROP PROCEDURE IF EXISTS UpdateBooking //
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings SET BookingDate = booking_date WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' updated') AS 'Confirmation';
END //

DROP PROCEDURE IF EXISTS AddBooking //
CREATE PROCEDURE AddBooking(IN booking_id INT, IN table_no INT, IN f_name VARCHAR(100), IN l_name VARCHAR(100), IN booking_date DATE, IN emp_id INT)
BEGIN
    INSERT INTO Bookings (BookingID, TableNo, GuestFirstName, GuestLastName, BookingDate, EmployeeID) 
    VALUES (booking_id, table_no, f_name, l_name, booking_date, emp_id);
    SELECT 'New booking added' AS 'Confirmation';
END //

DROP PROCEDURE IF EXISTS CancelBooking //
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS 'Confirmation';
END //

DELIMITER ;
