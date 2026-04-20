create database Driver_management;
use Driver_management;

CREATE TABLE Drivers (
  driver_id INT AUTO_INCREMENT PRIMARY KEY,
  driver_name VARCHAR(100) NOT NULL,
  status VARCHAR(20) NOT NULL,
  trust_score INT NOT NULL,
  distance_km DECIMAL(5,2) NOT NULL,
  CONSTRAINT `chk_trust_score_positive` CHECK (`trust_score` >= 0)
);
INSERT INTO `Drivers` (`driver_name`, `status`, `trust_score`, `distance_km`) VALUES
('Tài xế 01', 'AVAILABLE', 90, 1.5),  
('Tài xế 02', 'AVAILABLE', 93, 1.5), 
('Tài xế 03', 'AVAILABLE', 94, 1.0), 
('Tài xế 04', 'AVAILABLE', 87, 0.5),   
('Tài xế 05', 'AVAILABLE', 86, 2.0);  
SELECT `driver_id`, `driver_name`, `status`, `trust_score`, `distance_km`
FROM `Drivers`
WHERE `status` = 'AVAILABLE' 
  AND `trust_score` >= 80  
ORDER BY 
  `distance_km` ASC, 
  `trust_score` DESC;