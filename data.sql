-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommi
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` int unsigned NOT NULL AUTO_INCREMENT,
  `admin_username` varchar(50) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` text,
  `admin_password` varbinary(255) DEFAULT NULL,
  `admin_agree` enum('on','off') DEFAULT NULL,
  `profile_pic` varchar(20) DEFAULT NULL,
  `admin_phone` char(10) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_email` (`admin_email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (2,'anusha baditha','anusha@codegnan.com','vijayawada pb siddhartha nagar 61-90-12',_binary '$2b$12$m6eXOaalKlUXFRe.OnMCte9lDJJXi8wNT96Ym/4fEcUlj2baJH0HC','on','P5xE1t.PNG','None');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `item_id` binary(16) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `item_description` text NOT NULL,
  `price` bigint DEFAULT NULL,
  `quantity` varchar(50) DEFAULT NULL,
  `item_category` enum('home_appliances','electronics','fashion','grocery','sports','toys') DEFAULT NULL,
  `item_imgname` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `item_imgname` (`item_imgname`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\r\Â&\”¿ä\´\„ #Lê]\Ó','KLOSIA Women Embroidery Solid Anarkali Kurta and Pant Set with Dupatta','About this item\r\nElegant Design: Premium women‚Äôs kurta set with pant and dupatta, perfect for festivals, weddings, parties, and daily wear.\r\nComfortable Fabric: Made with soft and breathable fabric for all-day comfort ‚Äì ideal for office, casual outings, or special occasions.\r\nProduct Material:- Viscose | Colour:- Orange & Green | Pattern :- Solid & Embroidery | Dupatta :- Chanderi Cotton | Style:- Anarkali Kurta | Sleeve Length:- 3/4 Sleeve | Bottom:- Pant Includes a coordinated Anarkali kurta, ankle-length pants, and a stunning printed dupatta, offering a complete traditional look with minimal styling effort.\r\nComplete Outfit: This ethnic wear set includes a stylish kurta, matching pant, and dupatta ‚Äì a ready-to-wear suit set for women.\r\nSizes:- S, M, L, XL, XXL, 3XL, 4XL, 5XL (All Regular Sizes Available)',799,'5000','fashion','J0nF9x.jpg','2025-11-13 17:42:41',2),(_binary '6ôãv¿ä\´\„ #Lê]\Ó','Panasonic 20L Solo Microwave Oven (NN-ST26JMFDG, Silver, 51 Auto Menus)','About this item\r\n20L capacity: Suitable for bachelors & small families; power + innovation 800 watts of high power for fast, Even cooking and delicious results\r\nRe-Heat & Defrost: Auto programmed reheat and defrost modes ensure even heating or defrosting of food without compromising on the textures of flavour.\r\nAuto Cook 51 Menu: Choose from 51 preset recipes ranging from snacks to desserts to make every day meal a gourmet delight.\r\nVapor Clean: Keep oven odor free and stain free with the touch of a button',50000,'5000','electronics','T5pA3m.jpg','2025-11-13 17:43:50',2),(_binary '8\Âu_¿ã\´\„ #Lê]\Ó','BoldFit Running Shoes for Men - Anti-Slip Sports Shoes With Soft Sole Extra Grip for Running, Jogging, Gym - Blue-Neon UK 9','SUPERIOR CUSHIONING WITH ETPU MIDSOLE: Elevate your running experience with the Boldfit volt running shoes for man, equipped with an advanced ETPU midsole that provides exceptional cushioning and energy return. Designed to absorb impact and reduce strain on your feet and joints, this innovative technology ensures every step feels light, smooth, and effortless, giving you the confidence to push your limits and achieve your personal best in comfort.',1098,'2300','sports','B5gC5z.webp','2025-11-13 17:51:03',2),(_binary 'j£)&¿ä\´\„ #Lê]\Ó','Ambrane Unbreakable 3A Fast Charging 1.5m Braided Type C Cable for Smartphones, Tablets & other Type C devices, 480Mbps Data Sync, Quick Charge 3.0 (RCT15A, Black)','About this item\r\n3A Fast Charging - Delivers 3A fast charging and 480 Mbps data transfer speed.\r\nQuick Charge 2.0/ 3.0 - Supports Quick Charge (QC) 2.0/3.0 to deliver rapid charging speed.\r\nWide Compatibility - It is compatible with all Type-C enabled devices including Android smartphones, tablets and PC peripherals.\r\nUnbreakable - Made of special braided outer with rugged interior bindings, it is an ultra-durable cable that won‚Äôt be affected by daily rough usage.\r\nIdeal Length - It has an ideal length of 1.5 meters which is super convenient to use.\r\nMade in India - This product is Made in India at the Ambrane‚Äôs manufacturing facility in Haryana.\r\n180 Days Warranty - It comes with a 6 months warranty against manufacturing defects.',129,'50899','electronics','Y7tF4u.jpg','2025-11-13 17:45:17',2),(_binary 'ôB2¿ä\´\„ #Lê]\Ó','Habere India-All The Cultures Fabricating India Wicker Basket | Storage Baskets With Lid | Storage Baskets For Wardrobe | Picnic Box (Small) - Rectangular, Brown (27x22x16 cm)','About this item\r\nMATERIAL: Made with 100% Natural Wicker & waterhyacinth. Woven by hand, strong built frame that retains its shape.\r\nPREMIUM MATERIALS: This wicker/waterhyacinth basket is woven using original wicker which makes it healthy for your family and lasts for decades. Reasonable and considerate design is convenient for anyone to use.\r\nFEATURES: Nice and smart choice. No painting or wax coated. Very easy to clean up with damp cloth. Do not scrub with a harsh brush.\r\nSAVES SPACE: These storage baskets are stackable and multifunctional, hence they can be used to store hand towels, toiletries in bathroom. Spices, fruits & bread in kitchen. Keys, buttons, coins, remote control in living room & cosmetics in bedroom. Maximise your space by organising your belongings.\r\nPACKAGE CONTENTS: Length 27 CM x Width 22 CM x Height 16 CM.\r\nHANDMADE: The wicker/waterhyacinth basket is handwoven by craftsmen. Because it is handmade, there will be slight differences in size and colour. If there is deformation during use, please wet the basket with water and use heavy objects to shape and restore.',500,'56433','home_appliances','I5zW3n.jpg','2025-11-13 17:46:35',2),(_binary '\ƒ\÷˘±¿â\´\„ #Lê]\Ó','KLOSIA Women\'s Rayon Printed Anarkali Kurta and Pant with Dupatta Set','About this item\r\nFit Type: Anarkali Kurta; Anarkali Kurta set for women: Anarkali Kurta Pant and printed Dupatta Set\r\nProduct Material :- Viscose | Colour :- Teal Blue | Pattern :- Printed | Dupatta :- Chanderi Cotton |\r\nStyle :- Anarkali Kurta | Sleeve Length :- 3/4 Sleeve | Bottom :- Pant Includes a coordinated A-line kurta, ankle-length pants, and a stunning printed dupatta, offering a complete traditional look with minimal styling effort.\r\nShowcase timeless elegance with this beautifully crafted blue kurta set featuring intricate ethnic block prints and a contrasting maroon border ‚Äî perfect for festive, casual, and semi-formal occasions.\r\nSizes:- S, M, L, XL, XXL,3XL,4XL,5XL (All Regular Sizes Available)',799,'5000','fashion','A2tV6i.jpg','2025-11-13 17:40:39',2),(_binary '\–\“\˜í¿ä\´\„ #Lê]\Ó','4x4 Mini Monster Truck for Kids ‚Äì Friction Powered Stunt Car 360¬∞ Spin Action | Pack of 2 Push & Go Off-Road Vehicles | Toy Cars for Boys Ages 2‚Äì8 | Best Birthday Gift (Color May Vary)','About this item\r\nSTUNT 360¬∞ ROTATING : Different from ordinary truck toys, these friction toy cars can roll forward and backward to rev up their power, just push the toy trucks hard to revolve the wheels, then put the car upright can easily achieve 360¬∞ rotating stunt. Your younger child can easily master this cool stunt show and enjoy these cars all around the house for hours of fun. Popular toddler toys, suitable for your kids or toy cars lover.\r\nDURABLE & ANTI-COLLISION : Our 4 wheel inertia drive monster toy trucks are made of durable ABS plastic, with anti-collision protection, environment friendly and safely. High quality inflatable rubber wheels, anti-skid, shock resistant, with strong grip, being capable of driving stably in all terrains like beach, sand, grass or road.\r\nSOLID FRICTION POWERED : These truck toys with strong power 4 wheel inertia drive, just press the vehicle down and move it back slightly to get strong power, then release them quickly, these cars will run to all-direction with strong inertia power, double sides running, forward, backward, turn left, turn right, it keep on going no matter what it hits, give you a different cool experience.\r\nNO BATTERY NEEDED & ATTRACTIVE COLORS : Monster truck toys come in different eye-catching Combo bright colors, red, yellow, green, orange, stimulating toddlers\' recognition of color, also make the children\'s room full of vitality. With these monster toy trucks, your kids are able to build a racing game to gain more fun in the playing time.\r\nQUALITY BUILD : This car boasts extraordinary grip. It is designed with an anti-collision head, being capable of driving stably in all terrains like beach, sand, grass or concrete road, etc.\r\nSHOCKPROOF PROTECTION : Truck With 4 shockproof spring, the pull back truck can eliminate the vibration of uneven roads and make the driving smoother. Simulated tire grain makes the rubber tires more textured and shockproof.',145,'3400','toys','H2nL0z.jpg','2025-11-13 17:48:08',2),(_binary '\ı\ŒgH¿ä\´\„ #Lê]\Ó','Happilo Premium Natural Whole Cashews 500g Value Pack | Dry Fruits, Kaju, Healthy Snacks | Unsalted Cashew Nuts | Crunchy, Nutritious & Delicious Nuts | Rich in Protein, Magnesium & Phosphorus','About this item\r\nRich in Manganese, Potassium, Copper, Iron, Magnesium, Zinc and Selenium\r\nHigh protein, dietary fiber, no gluten, no GMO, zero trans fat, zero cholesterol\r\nProvides a good quantity of mono saturated fats.\r\nitem form: Whole, allergen information: cashews\r\nGood for an active lifestyle perfect for daily routine.\r\nHappilo Zip Lock Pouch with airtight seal to ensure the product is protected and fresh. Quality assured - Happilo products are rigorously tested against the industry\'s best quality standards.\r\n100% Natural crunchy cashew nuts. Organic : No',485,'450','grocery','E8iF5f.jpg','2025-11-13 17:49:11',2);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `orders_id` int NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext NOT NULL,
  `item_price` decimal(20,4) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `category` enum('home_appliances','electronics','fashion','grocery','sports','toys') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_id` (`orders_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orders_id`) REFERENCES `orders` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`item_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,8,_binary 'ôB2¿ä\´\„ #Lê]\Ó','Habere India-All The Cultures Fabricating India Wicker Basket | Storage Baskets With Lid | Storage Baskets For Wardrobe | Picnic Box (Small) - Rectangular, Brown (27x22x16 cm)',500.0000,1,500.00,'home_appliances',NULL),(2,9,_binary '\ƒ\÷˘±¿â\´\„ #Lê]\Ó','KLOSIA Women\'s Rayon Printed Anarkali Kurta and Pant with Dupatta Set',799.0000,1,799.00,'fashion',NULL),(3,9,_binary 'j£)&¿ä\´\„ #Lê]\Ó','Ambrane Unbreakable 3A Fast Charging 1.5m Braided Type C Cable for Smartphones, Tablets & other Type C devices, 480Mbps Data Sync, Quick Charge 3.0 (RCT15A, Black)',129.0000,1,129.00,'electronics',NULL),(4,10,_binary '\r\Â&\”¿ä\´\„ #Lê]\Ó','KLOSIA Women Embroidery Solid Anarkali Kurta and Pant Set with Dupatta',799.0000,2,1598.00,'fashion',NULL),(5,11,_binary '\–\“\˜í¿ä\´\„ #Lê]\Ó','4x4 Mini Monster Truck for Kids ‚Äì Friction Powered Stunt Car 360¬∞ Spin Action | Pack of 2 Push & Go Off-Road Vehicles | Toy Cars for Boys Ages 2‚Äì8 | Best Birthday Gift (Color May Vary)',145.0000,1,145.00,'toys','H2nL0z.jpg'),(6,12,_binary '\r\Â&\”¿ä\´\„ #Lê]\Ó','KLOSIA Women Embroidery Solid Anarkali Kurta and Pant Set with Dupatta',799.0000,1,799.00,'fashion','J0nF9x.jpg'),(7,13,_binary '8\Âu_¿ã\´\„ #Lê]\Ó','BoldFit Running Shoes for Men - Anti-Slip Sports Shoes With Soft Sole Extra Grip for Running, Jogging, Gym - Blue-Neon UK 9',1098.0000,1,1098.00,'sports','B5gC5z.webp');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(100) NOT NULL,
  `payment_id` varchar(100) NOT NULL,
  `user` varchar(6) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_RjaicREZUE2GYF','pay_RjairI3Ss6qj5u','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:49:40'),(2,'order_Rjaj5XR5qags0b','pay_Rjak0eDvq3rk3F','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:50:45'),(3,'order_RjakF2oGSh6JWP','pay_RjalHJ0rhIBA9h','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:51:58'),(4,'order_RjalWaiuDVQN8d','pay_RjamF4ZNNYfTLp','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:52:52'),(5,'order_RjalWaiuDVQN8d','pay_RjamF4ZNNYfTLp','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:53:13'),(6,'order_Rjan0XeNNHPm1u','pay_Rjanxr4ySo3YPI','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 18:54:30'),(7,'order_RjaueOb17tr9k6','pay_RjauqMTvCSko4L','S5tD6x',1444.00,40.00,72.20,1556.20,'paid','2025-11-24 19:01:00'),(8,'order_Rjaz7Zxwinm3jF','pay_RjazJKpsztYAHr','S5tD6x',1299.00,40.00,64.95,1403.95,'paid','2025-11-24 19:05:14'),(9,'order_Rjb9uh77YFKLrY','pay_RjbAEYZHxEY1xp','S5tD6x',928.00,40.00,46.40,1014.40,'paid','2025-11-24 19:15:43'),(10,'order_RjyTXgi5fTprkW','pay_RjyTpigL6fmYyV','S5tD6x',1598.00,40.00,79.90,1717.90,'paid','2025-11-25 18:04:05'),(11,'order_RjzTdJZeSHWSKG','pay_RjzToe396nDNzU','S5tD6x',145.00,40.00,7.25,192.25,'paid','2025-11-25 19:02:46'),(12,'order_RlAimReyKGxNFn','pay_RlAixGOg7k0Obk','S5tD6x',799.00,40.00,39.95,878.95,'paid','2025-11-28 18:41:42'),(13,'order_RlAssNSL59jjw4','pay_RlAtURrPKQu8kN','S5tD6x',1098.00,40.00,54.90,1192.90,'paid','2025-11-28 18:51:40');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int unsigned NOT NULL AUTO_INCREMENT,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `review_text` longtext,
  `itemid` binary(16) DEFAULT NULL,
  `added_by` varchar(6) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `itemid` (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `review_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `review_ibfk_2` FOREIGN KEY (`added_by`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,'4','good nice fabric',_binary '\r\Â&\”¿ä\´\„ #Lê]\Ó','S5tD6x','2025-11-27 19:17:05'),(2,'4','good nice fabric',_binary '\r\Â&\”¿ä\´\„ #Lê]\Ó','S5tD6x','2025-11-27 19:17:43');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` varchar(6) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `user_phno` varchar(10) NOT NULL,
  `usergender` enum('male','female','other') DEFAULT NULL,
  `useraddress` text NOT NULL,
  `userpassword` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `user_phno` (`user_phno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES ('S5tD6x','anusha','anusha@codegnan.com','1231231','female','vijayawada pb siddhartha nagar 61-90-12',_binary '$2b$12$iBtaNezDI.20MADj9oK1RehsnSX4BY7zlTKg4z4VHa1PNwn97AbGq');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-29 18:22:29
