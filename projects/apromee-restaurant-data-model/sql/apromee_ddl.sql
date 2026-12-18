-- MySQL Workbench Synchronization
-- Generated: 2026-12-12 03:57
-- Model: Apromée
-- Version: 1.0
-- Project: Apromée fast-food restaurant chain
-- Author: Evan Promise

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `apromee` DEFAULT CHARACTER SET utf8 ;

CREATE TABLE IF NOT EXISTS `apromee`.`ticket` (
  `ticket_id` BIGINT(20) NOT NULL,
  `restaurant_id` SMALLINT(6) NOT NULL,
  `timeplaced` DATETIME NOT NULL COMMENT 'Date and time of purchase',
  `total_product` DECIMAL(10,2) NOT NULL COMMENT 'Subtotal before tax, as printed',
  `discount_amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Loyalty discount, 5% of total_product, as printed',
  `total_tax` DECIMAL(10,2) NOT NULL COMMENT 'VAT charged, as printed ',
  `total_order` DECIMAL(10,2) NOT NULL COMMENT 'Total paid, as printed',
  `order_type_id` CHAR(1) NOT NULL,
  `staff_id` INT(11) NOT NULL,
  `customer_id` INT(11) NULL DEFAULT NULL COMMENT 'Loyalty member; NULL when no card is shown',
  `delivery_address_id` INT(11) NULL DEFAULT NULL COMMENT 'Delivery orders only; NULL otherwise',
  PRIMARY KEY (`ticket_id`),
  INDEX `restaurant_id_idx` (`restaurant_id` ASC) VISIBLE,
  INDEX `fk_ticket_order_type_idx` (`order_type_id` ASC) VISIBLE,
  INDEX `fk_ticket_staff_idx` (`staff_id` ASC) VISIBLE,
  INDEX `fk_ticket_customer_idx` (`customer_id` ASC) VISIBLE,
  INDEX `fk_ticket_delivery_address_idx` (`delivery_address_id` ASC) VISIBLE,
  CONSTRAINT `fk_ticket_restaurant`
    FOREIGN KEY (`restaurant_id`)
    REFERENCES `apromee`.`restaurant` (`restaurant_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_order_type`
    FOREIGN KEY (`order_type_id`)
    REFERENCES `apromee`.`order_type` (`order_type_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_staff`
    FOREIGN KEY (`staff_id`)
    REFERENCES `apromee`.`staff` (`staff_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_customer`
    FOREIGN KEY (`customer_id`)
    REFERENCES `apromee`.`customer` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_delivery_address`
    FOREIGN KEY (`delivery_address_id`)
    REFERENCES `apromee`.`address` (`address_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`currency` (
  `currency_id` CHAR(3) NOT NULL COMMENT 'ISO 4217 code: EUR, GBP',
  `name` VARCHAR(45) NOT NULL COMMENT 'Euro, Pound sterling',
  `symbol` VARCHAR(5) NOT NULL COMMENT '€, £',
  PRIMARY KEY (`currency_id`),
  UNIQUE INDEX `name_UNIQUE` (`name` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`exchange_rate` (
  `currency_id` CHAR(3) NOT NULL,
  `rate_month` DATE NOT NULL COMMENT 'First day of the month, e.g. 2026-11-01',
  `rate_to_eur` DECIMAL(12,6) NOT NULL COMMENT '1 unit of this currency = X EUR. EUR rows = 1.000000',
  PRIMARY KEY (`currency_id`, `rate_month`),
  CONSTRAINT `fk_exchange_rate_currency`
    FOREIGN KEY (`currency_id`)
    REFERENCES `apromee`.`currency` (`currency_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`country` (
  `country_id` CHAR(2) NOT NULL COMMENT 'ISO 3166 code: ES, PT, GB',
  `name` VARCHAR(60) NOT NULL COMMENT 'Spain',
  `currency_id` CHAR(3) NOT NULL COMMENT 'The country\'s currency',
  `vat_rate` DECIMAL(5,2) NOT NULL COMMENT 'Restaurant VAT % (varies by country), e.g. 10.00',
  PRIMARY KEY (`country_id`),
  UNIQUE INDEX `name_UNIQUE` (`name` ASC) VISIBLE,
  INDEX `currency_id_idx` (`currency_id` ASC) VISIBLE,
  CONSTRAINT `fk_country_currency`
    FOREIGN KEY (`currency_id`)
    REFERENCES `apromee`.`currency` (`currency_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`zipcode` (
  `zipcode` VARCHAR(10) NOT NULL COMMENT 'Keeps leading zeros (08001) and letters (SW1A 1AA)',
  `country_id` CHAR(2) NOT NULL,
  `city` VARCHAR(60) NOT NULL,
  `state` VARCHAR(60) NULL DEFAULT NULL,
  PRIMARY KEY (`zipcode`, `country_id`),
  INDEX `country_id_idx` (`country_id` ASC) VISIBLE,
  CONSTRAINT `fk_zipcode_country`
    FOREIGN KEY (`country_id`)
    REFERENCES `apromee`.`country` (`country_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`address_type` (
  `address_type_id` CHAR(1) NOT NULL COMMENT 'S for Street, A for Avenue, B for Boulevard, R for Road',
  `description` VARCHAR(45) NOT NULL COMMENT 'Street, Avenue, Boulevard, Road',
  PRIMARY KEY (`address_type_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`address` (
  `address_id` INT(11) NOT NULL,
  `address_type_id` CHAR(1) NOT NULL,
  `name` VARCHAR(80) NOT NULL,
  `number` VARCHAR(10) NOT NULL,
  `zipcode` VARCHAR(10) NOT NULL,
  `country_id` CHAR(2) NOT NULL,
  PRIMARY KEY (`address_id`),
  INDEX `address_type_id_idx` (`address_type_id` ASC) VISIBLE,
  CONSTRAINT `fk_address_address_type`
    FOREIGN KEY (`address_type_id`)
    REFERENCES `apromee`.`address_type` (`address_type_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_address_zipcode`
    FOREIGN KEY (`zipcode` , `country_id`)
    REFERENCES `apromee`.`zipcode` (`zipcode` , `country_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`restaurant` (
  `restaurant_id` SMALLINT(6) NOT NULL,
  `name` VARCHAR(60) NOT NULL COMMENT 'eg: Madrid Salamanca',
  `address_id` INT(11) NOT NULL,
  PRIMARY KEY (`restaurant_id`),
  UNIQUE INDEX `address_id_UNIQUE` (`address_id` ASC) VISIBLE,
  CONSTRAINT `fk_restaurant_address`
    FOREIGN KEY (`address_id`)
    REFERENCES `apromee`.`address` (`address_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`category` (
  `category_id` TINYINT(4) NOT NULL,
  `description` VARCHAR(45) NOT NULL COMMENT 'Burgers, Chicken, Sides, Drinks, Desserts',
  PRIMARY KEY (`category_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`dish` (
  `dish_id` INT(11) NOT NULL,
  `name` VARCHAR(60) NOT NULL COMMENT 'eg: \"Classic Burger\"',
  `category_id` TINYINT(4) NOT NULL,
  PRIMARY KEY (`dish_id`),
  UNIQUE INDEX `name_UNIQUE` (`name` ASC) VISIBLE,
  INDEX `category_id_idx` (`category_id` ASC) VISIBLE,
  CONSTRAINT `fk_dish_category`
    FOREIGN KEY (`category_id`)
    REFERENCES `apromee`.`category` (`category_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`dish_price` (
  `dish_id` INT(11) NOT NULL,
  `country_id` CHAR(2) NOT NULL,
  `price` DECIMAL(8,2) NOT NULL COMMENT 'Current selling price, before VAT, in the country\'s currency',
  `cost` DECIMAL(8,2) NOT NULL COMMENT 'Current unit cost (ingredients + packaging), same currency',
  PRIMARY KEY (`dish_id`, `country_id`),
  INDEX `country_id_idx` (`country_id` ASC) VISIBLE,
  CONSTRAINT `fk_dish_price_dish`
    FOREIGN KEY (`dish_id`)
    REFERENCES `apromee`.`dish` (`dish_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_dish_price_country`
    FOREIGN KEY (`country_id`)
    REFERENCES `apromee`.`country` (`country_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`payment` (
  `ticket_id` BIGINT(20) NOT NULL,
  `numseq` TINYINT(4) NOT NULL,
  `payment_type_id` CHAR(1) NOT NULL,
  `amount` DECIMAL(10,2) NOT NULL,
  `card_last4` CHAR(4) NULL DEFAULT NULL,
  `auth_reference` VARCHAR(20) NULL DEFAULT NULL COMMENT 'Card approval reference; NULL for cash',
  `tip_amount` DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`ticket_id`, `numseq`),
  INDEX `payment_type_id_idx` (`payment_type_id` ASC) VISIBLE,
  CONSTRAINT `fk_payment_payment_type`
    FOREIGN KEY (`payment_type_id`)
    REFERENCES `apromee`.`payment_type` (`payment_type_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_payment_ticket`
    FOREIGN KEY (`ticket_id`)
    REFERENCES `apromee`.`ticket` (`ticket_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`ticket_item` (
  `ticket_id` BIGINT(20) NOT NULL,
  `numseq` SMALLINT(6) NOT NULL,
  `dish_id` INT(11) NOT NULL,
  `quantity` SMALLINT(5) UNSIGNED NOT NULL DEFAULT 1,
  `unit_price` DECIMAL(8,2) NOT NULL COMMENT 'Price at the moment of sale',
  `unit_cost` DECIMAL(8,2) NOT NULL COMMENT 'Cost at the moment of sale, needed for profit',
  PRIMARY KEY (`ticket_id`, `numseq`),
  INDEX `dish_id_idx` (`dish_id` ASC) VISIBLE,
  CONSTRAINT `fk_ticket_item_ticket`
    FOREIGN KEY (`ticket_id`)
    REFERENCES `apromee`.`ticket` (`ticket_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_item_dish`
    FOREIGN KEY (`dish_id`)
    REFERENCES `apromee`.`dish` (`dish_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`payment_type` (
  `payment_type_id` CHAR(1) NOT NULL COMMENT 'C for Cash, V for Visa, M for Mastercard, A for American Express',
  `description` VARCHAR(30) NOT NULL COMMENT 'Cash, Visa, Mastercard, American Express',
  PRIMARY KEY (`payment_type_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`order_type` (
  `order_type_id` CHAR(1) NOT NULL COMMENT 'I for Dine-in, T for Takeaway, D for Delivery, R for Drive-thru',
  `description` VARCHAR(45) NOT NULL COMMENT 'Dine-in, Takeaway, Delivery, Drive-thru',
  PRIMARY KEY (`order_type_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`role` (
  `role_id` CHAR(1) NOT NULL COMMENT 'C for Cashier, W for Waiter, K for Kitchen crew, M for Shift manager',
  `description` VARCHAR(45) NOT NULL COMMENT 'Cashier, Waiter, Kitchen crew, Shift manager',
  PRIMARY KEY (`role_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`staff` (
  `staff_id` INT(11) NOT NULL,
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `role_id` CHAR(1) NOT NULL,
  `restaurant_id` SMALLINT(6) NOT NULL,
  `hire_date` DATE NOT NULL,
  `leave_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  INDEX `fk_staff_role_idx` (`role_id` ASC) VISIBLE,
  INDEX `fk_staff_restaurant_idx` (`restaurant_id` ASC) VISIBLE,
  CONSTRAINT `fk_staff_role`
    FOREIGN KEY (`role_id`)
    REFERENCES `apromee`.`role` (`role_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_staff_restaurant`
    FOREIGN KEY (`restaurant_id`)
    REFERENCES `apromee`.`restaurant` (`restaurant_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `apromee`.`gender` (
  `gender_id` CHAR(1) NOT NULL COMMENT 'F for Female, M for Male, X for Other, N for Prefer not to say',
  `description` VARCHAR(45) NOT NULL COMMENT 'Female, Male, Other, Prefer not to say',
  PRIMARY KEY (`gender_id`),
  UNIQUE INDEX `description_UNIQUE` (`description` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8
COMMENT = 'Gender options for loyalty members';

CREATE TABLE IF NOT EXISTS `apromee`.`customer` (
  `customer_id` INT(11) NOT NULL,
  `card_number` VARCHAR(20) NOT NULL COMMENT 'Number on the loyalty card; a replacement card gets a new number',
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `birth_date` DATE NULL DEFAULT NULL COMMENT 'Optional, used for age groups',
  `gender_id` CHAR(1) NULL DEFAULT NULL COMMENT 'Optional',
  `zipcode` VARCHAR(10) NOT NULL COMMENT 'Home postcode only, no street address',
  `country_id` CHAR(2) NOT NULL,
  `signup_date` DATE NOT NULL COMMENT 'Date the customer joined the loyalty programme',
  PRIMARY KEY (`customer_id`),
  UNIQUE INDEX `card_number_UNIQUE` (`card_number` ASC) VISIBLE,
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE,
  INDEX `fk_customer_gender_idx` (`gender_id` ASC) VISIBLE,
  INDEX `fk_customer_zipcode_idx` (`zipcode` ASC, `country_id` ASC) VISIBLE,
  CONSTRAINT `fk_customer_gender`
    FOREIGN KEY (`gender_id`)
    REFERENCES `apromee`.`gender` (`gender_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_customer_zipcode`
    FOREIGN KEY (`zipcode` , `country_id`)
    REFERENCES `apromee`.`zipcode` (`zipcode` , `country_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8
COMMENT = 'Loyalty card holders; one row per member';


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
