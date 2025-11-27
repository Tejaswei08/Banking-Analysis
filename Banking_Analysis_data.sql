create database banking_case;
Use banking_case;
show tables;
select * from customer;

-- Stored procedure to get client demographic details
DELIMITER $$
CREATE PROCEDURE sp_GetClientDemographics()
BEGIN
    SELECT
        c.ClientNumber,
        c.Age,
        c.`Marital Status`,
        g.Gender
    FROM
        `Clients - Banking` c
    INNER JOIN
        Gender g ON c.ClientNumber = g.ClientNumber;
END$$
DELIMITER ;

-- Stored procedure to get investment advisor details
DELIMITER $$
CREATE PROCEDURE sp_GetInvestmentAdvisors()
BEGIN
    SELECT
        `ClientNumber`,
        `Investment Advisor`
    FROM
        `Investment Advisor`;
END$$
DELIMITER ;

-- Stored procedure to get banking relationship summary
DELIMITER $$
CREATE PROCEDURE sp_GetBankingRelationships()
BEGIN
    SELECT
        `ClientNumber`,
        `Number of Banking products held`
    FROM
        `Banking Relationship`;
END$$
DELIMITER ;
