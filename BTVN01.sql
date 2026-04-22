
USE riki;


CREATE TABLE Products (
    
    productId INT NOT NULL AUTO_INCREMENT,


    productName VARCHAR(255) NOT NULL,
    
    
    price DECIMAL(15, 2) NOT NULL,
    
    
    stock INT DEFAULT 0,
    
    PRIMARY KEY (productId),
    
  
    CONSTRAINT CHK_ProductPrice CHECK (price >= 0),
    CONSTRAINT CHK_ProductStock CHECK (stock >= 0)
);

ALTER TABLE CUSTOMERS 
MODIFY Email VARCHAR(100) NOT NULL UNIQUE;

ALTER TABLE CUSTOMERS 
ADD CONSTRAINT CHK_CustomerAge CHECK (Age >= 0 AND Age <= 150);