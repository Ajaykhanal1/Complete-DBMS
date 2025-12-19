-- 						Trigger in DBMS
--                         
-- it is a database object.
-- special type of Stored Procedure that is executed automatically when event occurs.
-- we can define trigger BEFORE or AFTER event.
-- Event--> DDL -- CREATE ALTER DROP
-- 		 DML -- INSERT UPDATE DELETE
--          
-- Triggers are not executed manually.
-- Triggers does not receive any parameter

-- We cannot define, commit and rollback command in body part of trigger.

-- Advantage -->
-- -- Used to enforce business rules.
-- -- Used to enforce data integrity
-- -- Helps to validate data before insertion or modifiction
-- -- To maintain log for audit purpose.
-- -- Runs on server side which increase performance and decreases network traffic.

-- Disadvantage -->
-- -- User cannot see ( invisible ) because it execute automatically , 
-- 	difficulty in trouble shotting.
-- -- We can not define same trigger with same event, timing, table.


-- Syntax  -->
-- CREATE TRIGGER <TRIGGER_NAME>
-- ON TABLE <TABLE_NAME>
-- AFTER|BEFORE [INSERT|UPDATE|DELETE] <-- Event -->
-- AS
-- 	SQL statement  <-- Action -->
--     
--     
-- Type of trigger -->
-- - DDL
-- - DML
-- - Logon
