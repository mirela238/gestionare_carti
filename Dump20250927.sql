CREATE DATABASE  IF NOT EXISTS `baza_date` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `baza_date`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: baza_date
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `accounts_actionlog`
--

DROP TABLE IF EXISTS accounts_actionlog;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_actionlog (
  id bigint NOT NULL AUTO_INCREMENT,
  `timestamp` datetime(6) NOT NULL,
  user_id bigint NOT NULL,
  action_type varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  details longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  KEY accounts_actionlog_user_id_581081b7_fk_accounts_customuser_id (user_id),
  CONSTRAINT accounts_actionlog_user_id_581081b7_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES accounts_customuser (id)
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_actionlog`
--

LOCK TABLES accounts_actionlog WRITE;
/*!40000 ALTER TABLE accounts_actionlog DISABLE KEYS */;
INSERT INTO accounts_actionlog VALUES (109,'2025-09-26 20:12:12.566958',1,'add ','A adăugat autorul Mihai Eminescu'),(110,'2025-09-26 20:13:34.796262',1,'search','A căutat autori după naționalitate: \'Rom\''),(111,'2025-09-26 20:13:36.623953',1,'search','A căutat autori după naționalitate: \'Rom\''),(112,'2025-09-26 20:13:37.549522',1,'search','A căutat autori după naționalitate: \'Rom\''),(113,'2025-09-26 20:14:15.735870',1,'add ','A adăugat autorul Charlotte Bronte'),(114,'2025-09-26 20:14:19.931780',1,'search','A căutat autori după naționalitate: \'Rom\''),(115,'2025-09-26 20:14:51.751583',1,'view','A vazut autorul Mihai Eminescu'),(116,'2025-09-26 20:15:54.890865',1,'view','A vazut autorul Mihai Eminescu'),(117,'2025-09-26 20:19:58.855583',1,'view','A vazut autorul Mihai Eminescu'),(118,'2025-09-26 20:23:24.804404',1,'search','A căutat autori după naționalitate: \'ch\''),(119,'2025-09-26 20:23:33.910743',1,'view','A vazut autorul Mihai Eminescu'),(120,'2025-09-26 20:33:48.524991',1,'add','A adăugat cartea Jane Eyre (ISBN: 9789786045288)'),(121,'2025-09-26 20:59:34.516530',1,'logout','Utilizatorul Admin s-a deconectat'),(122,'2025-09-26 21:13:14.834030',1,'login','Utilizatorul Admin s-a autentificat'),(123,'2025-09-26 21:13:53.817378',1,'logout','Utilizatorul Admin s-a deconectat'),(124,'2025-09-26 21:17:02.833793',2,'login','Utilizatorul mirela_23 s-a autentificat'),(125,'2025-09-26 21:18:01.249509',2,'logout','Utilizatorul mirela_23 s-a deconectat'),(126,'2025-09-26 21:18:07.917762',1,'login','Utilizatorul Admin s-a autentificat'),(127,'2025-09-26 21:20:03.651465',1,'add','A adăugat cartea Mara (ISBN: 9789734256263)'),(128,'2025-09-26 21:23:02.188579',1,'add','A adăugat cartea Pădurea Spânzuraților (ISBN: 9799736934963)'),(129,'2025-09-26 21:25:33.549046',1,'add','A adăugat cartea Poezii Alese (ISBN: 9789739913984)'),(130,'2025-09-26 21:37:50.130126',1,'add','A adăugat cartea Mândrie și Prejudecată (ISBN: 9782432774985)'),(131,'2025-09-26 21:40:03.787228',1,'add ','A adăugat autorul Terry Pratchett'),(132,'2025-09-26 21:41:01.417420',1,'add ','A adăugat autorul Neil Gaiman'),(133,'2025-09-26 21:44:15.482658',1,'add','A adăugat cartea Good Omens (ISBN: 9792436714940)'),(134,'2025-09-26 21:45:44.770139',1,'add ','A adăugat autorul James D Watson'),(135,'2025-09-26 21:50:39.502277',1,'add','A adăugat cartea Divina Comedie (ISBN: 9788918651781)'),(136,'2025-09-26 21:52:52.073696',1,'view','A vazut autorul Mihai Eminescu'),(137,'2025-09-26 22:10:18.043355',1,'logout','Utilizatorul Admin s-a deconectat'),(138,'2025-09-27 09:16:59.684323',1,'login','Utilizatorul Admin s-a autentificat'),(139,'2025-09-27 09:20:13.491044',1,'logout','Utilizatorul Admin s-a deconectat'),(140,'2025-09-27 09:28:09.385787',4,'login','Utilizatorul Alina s-a autentificat'),(141,'2025-09-27 09:30:23.448989',4,'search','A căutat autori după naționalitate: \'neil\''),(142,'2025-09-27 09:30:37.421266',4,'search','A căutat autori după naționalitate: \'usa\''),(143,'2025-09-27 09:30:56.188987',4,'search','A căutat în cărți: \'jane\''),(144,'2025-09-27 09:31:05.599798',4,'search','A căutat în cărți: \'978\''),(145,'2025-09-27 12:42:49.224265',1,'view','A vazut autorul Mihai Eminescu'),(146,'2025-09-27 13:37:29.855064',4,'login','Utilizatorul Alina s-a autentificat'),(147,'2025-09-27 13:38:26.060670',4,'logout','Utilizatorul Alina s-a deconectat'),(148,'2025-09-27 13:50:18.760235',4,'login','Utilizatorul Alina s-a autentificat'),(149,'2025-09-27 13:57:36.312427',4,'search','A căutat autori după naționalitate: \'Liviu\''),(150,'2025-09-27 13:59:55.839715',4,'search','A căutat autori după naționalitate: \'romania\''),(151,'2025-09-27 14:05:59.976195',4,'search','A căutat în cărți: \'ggg\''),(154,'2025-09-27 14:09:49.533876',4,'search','A căutat în cărți: \'ioan\''),(157,'2025-09-27 14:15:53.700413',1,'search','A căutat în cărți: \'slavici\''),(158,'2025-09-27 14:16:22.567466',1,'search','A căutat în cărți: \'978\''),(159,'2025-09-27 14:16:36.283068',1,'search','A căutat în cărți: \' 9789786\''),(160,'2025-09-27 14:16:51.145648',1,'search','A căutat în cărți: \'9789786\''),(161,'2025-09-27 14:26:57.765209',5,'login','Utilizatorul Mihai s-a autentificat'),(162,'2025-09-27 14:36:45.669515',5,'login','Utilizatorul Mihai s-a autentificat'),(163,'2025-09-27 14:42:40.650601',5,'logout','Utilizatorul Mihai s-a deconectat'),(164,'2025-09-27 14:42:48.596440',1,'login','Utilizatorul Admin s-a autentificat'),(165,'2025-09-27 15:00:32.472860',1,'add','A adăugat cartea Culoarea magiei (ISBN: 9792434197238)'),(166,'2025-09-27 15:04:39.175633',1,'add','A adăugat cartea Talismanul (ISBN: 9786755592121)'),(167,'2025-09-27 15:05:09.563372',1,'update','A modificat cartea Talismanul 9786755592121'),(168,'2025-09-27 15:09:02.751290',1,'add','A adăugat cartea Marșul cel lung (ISBN: 9796756435668)'),(169,'2025-09-27 15:15:44.941061',1,'add','A adăugat cartea Rațiune și Simțire (ISBN: 9782438092055)'),(170,'2025-09-27 15:17:18.351465',1,'add','A adăugat cartea Persuasiune (ISBN: 9782438505234)'),(171,'2025-09-27 15:19:13.927436',1,'add','A adăugat cartea Harry Potter și Piatra Filozofală (ISBN: 9782438031182)'),(172,'2025-09-27 15:20:55.693381',1,'add','A adăugat cartea Harry Potter și Pocalul de Foc (ISBN: 9782434369730)'),(173,'2025-09-27 15:25:14.524004',1,'add','A adăugat cartea Alchimistul (ISBN: 9784451718694)'),(174,'2025-09-27 15:27:14.298196',1,'add','A adăugat cartea O scurtă istorie a timpului (ISBN: 9782435013126)'),(175,'2025-09-27 15:29:14.653647',1,'delete','A sters cartea Jane Eyre 9789786045288'),(176,'2025-09-27 15:30:16.199785',1,'add','A adăugat cartea Jane Eyre (ISBN: 9792439879492)'),(177,'2025-09-27 15:31:59.578774',1,'add','A adăugat cartea Marele Gatsby (ISBN: 9796755134630)'),(178,'2025-09-27 15:33:31.693534',1,'add','A adăugat cartea Doamna Bovary (ISBN: 9789780063061)'),(179,'2025-09-27 15:38:31.008155',1,'add','A adăugat cartea Don Quijote de la Mancha (ISBN: 9781292722557)'),(180,'2025-09-27 15:39:45.957964',1,'add','A adăugat cartea Baltagul (ISBN: 9789735109878)'),(181,'2025-09-27 15:40:57.404906',1,'add','A adăugat cartea Ion (ISBN: 9789737325050)'),(182,'2025-09-27 15:42:58.279772',1,'add','A adăugat cartea Metamorfoza (ISBN: 9789793381921)'),(183,'2025-09-27 15:45:09.019314',1,'add ','A adăugat autorul Trevor Hastie'),(184,'2025-09-27 15:45:33.936668',1,'add ','A adăugat autorul Robert Tibshirani'),(185,'2025-09-27 15:46:44.485960',1,'add','A adăugat cartea The Elements of Statistical Learning (ISBN: 9796759466306)'),(186,'2025-09-27 15:47:54.213430',1,'delete','A sters autorul Charlotte Bronte'),(187,'2025-09-27 15:48:24.475635',1,'update','A modificat cartea Jane Eyre 9792439879492');
/*!40000 ALTER TABLE accounts_actionlog ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_author`
--

DROP TABLE IF EXISTS accounts_author;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_author (
  id int NOT NULL AUTO_INCREMENT,
  first_name varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  last_name varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  country_id int NOT NULL,
  PRIMARY KEY (id),
  KEY accounts_author_country_id_0adbb2d0_fk_accounts_country_id (country_id),
  CONSTRAINT accounts_author_country_id_0adbb2d0_fk_accounts_country_id FOREIGN KEY (country_id) REFERENCES accounts_country (id)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_author`
--

LOCK TABLES accounts_author WRITE;
/*!40000 ALTER TABLE accounts_author DISABLE KEYS */;
INSERT INTO accounts_author VALUES (23,'Mihai','Eminescu',1),(25,'Ioan','Slavici',1),(26,'Liviu','Rebreanu',1),(27,'Otilia','Cazimir',1),(28,'Jane','Austin',6),(29,'Terry','Pratchett',6),(30,'Neil','Gaiman',9),(31,'James D','Watson',9),(32,'Dante','Alighieri',8),(33,'Stephen','King',9),(34,'Peter','Straub',9),(35,'J.K','Rowling',6),(36,'Paulo','Coelho',10),(37,'Stephen','Hawking',6),(38,'F. Scott','Fitzgerald',9),(39,'Gustave','Flaubert',2),(40,'Miguel de','Cervntes',7),(41,'Mihail','Sadoveanu',1),(42,'Franz','Kafka',3),(43,'Trevor','Hastie',9),(44,'Robert','Tibshirani',11),(45,'Jerome','Friedman',9),(46,'Charlotte','Bronte',6);
/*!40000 ALTER TABLE accounts_author ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_book`
--

DROP TABLE IF EXISTS accounts_book;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_book (
  id int NOT NULL AUTO_INCREMENT,
  title varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  cover_image varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  filmed varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  movie_title varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  isbn varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  genre_id int NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY isbn_full (isbn),
  KEY accounts_book_genre_id_9bdb83c9_fk_accounts_genre_id (genre_id),
  CONSTRAINT accounts_book_genre_id_9bdb83c9_fk_accounts_genre_id FOREIGN KEY (genre_id) REFERENCES accounts_genre (id)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_book`
--

LOCK TABLES accounts_book WRITE;
/*!40000 ALTER TABLE accounts_book DISABLE KEYS */;
INSERT INTO accounts_book VALUES (36,'Mara','covers/download_1.jpeg','da','Dincolo de pod','9789734256263',1),(37,'Pădurea Spânzuraților','covers/download_2.jpeg','da','Pădurea Spînzuraților','9799736934963',1),(38,'Poezii Alese','covers/download_3.jpeg','nu','','9789739913984',2),(39,'Mândrie și Prejudecată','covers/download_4.jpeg','da','Pride and Prejudice','9782432774985',7),(40,'Good Omens','covers/shopping.webp','nu','','9792436714940',5),(41,'Divina Comedie','covers/download_6.jpeg','nu','The Race for the Double Helix','9788918651781',2),(42,'Moara cu Noroc','covers/content.jpeg','da','La Moara cu Noroc','',8),(43,'Culoarea magiei','covers/download_7.jpeg','da','The Colour of Magic','9792434197238',5),(44,'Talismanul','covers/download_8.jpeg','nu','','9786755592121',5),(45,'Marșul cel lung','covers/download_10.jpeg','da','The Long Walk','9796756435668',1),(46,'Rațiune și Simțire','covers/download_12.jpeg','da','Sense and Sensibility','9782438092055',7),(47,'Persuasiune','covers/download_13.jpeg','da','Persuasion','9782438505234',1),(48,'Harry Potter și Piatra Filozofală','covers/download_14.jpeg','da','Harry Potter and the Philosopher’s Stone','9782438031182',5),(49,'Harry Potter și Pocalul de Foc','covers/download_15.jpeg','da','Harry Potter and the Goblet of Fire','9782434369730',5),(50,'Alchimistul','covers/download_16.jpeg','nu','','9784451718694',10),(51,'O scurtă istorie a timpului','covers/download_17.jpeg','da','A Brief History of Time','9782435013126',4),(52,'Jane Eyre','covers/download_MtjMY21.jpeg','da','Jane Eyre','9792439879492',1),(53,'Marele Gatsby','covers/download_18.jpeg','da','Marele Gatsby','9796755134630',6),(54,'Doamna Bovary','covers/images.jpeg','da','Madame Bovary','9789780063061',6),(55,'Don Quijote de la Mancha','covers/download_20.jpeg','da','Don Quixote','9781292722557',8),(56,'Baltagul','covers/download_21.jpeg','da','Baltagul','9789735109878',6),(57,'Ion','covers/download_22.jpeg','da','Ion: Blestemul pământului, blestemul iubirii','9789737325050',6),(58,'Metamorfoza','covers/download_23.jpeg','nu','','9789793381921',10),(59,'The Elements of Statistical Learning','covers/download_24.jpeg','nu','','9796759466306',4);
/*!40000 ALTER TABLE accounts_book ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_book_authors`
--

DROP TABLE IF EXISTS accounts_book_authors;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_book_authors (
  id bigint NOT NULL AUTO_INCREMENT,
  book_id int NOT NULL,
  author_id int NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY accounts_book_authors_book_id_author_id_4f910051_uniq (book_id,author_id),
  KEY accounts_book_authors_author_id_b491b663_fk_accounts_author_id (author_id),
  CONSTRAINT accounts_book_authors_author_id_b491b663_fk_accounts_author_id FOREIGN KEY (author_id) REFERENCES accounts_author (id),
  CONSTRAINT accounts_book_authors_book_id_93c98c73_fk_accounts_book_id FOREIGN KEY (book_id) REFERENCES accounts_book (id)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_book_authors`
--

LOCK TABLES accounts_book_authors WRITE;
/*!40000 ALTER TABLE accounts_book_authors DISABLE KEYS */;
INSERT INTO accounts_book_authors VALUES (47,36,25),(48,37,26),(49,38,27),(50,39,28),(51,40,29),(52,40,30),(53,41,32),(54,42,25),(55,43,29),(56,44,33),(57,44,34),(58,45,33),(59,46,28),(60,47,28),(61,48,35),(62,49,35),(63,50,36),(64,51,37),(75,52,46),(66,53,38),(67,54,39),(68,55,40),(69,56,41),(70,57,26),(71,58,42),(72,59,43),(73,59,44),(74,59,45);
/*!40000 ALTER TABLE accounts_book_authors ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_country`
--

DROP TABLE IF EXISTS accounts_country;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_country (
  id int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  isbn_code varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY isbn_code (isbn_code)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_country`
--

LOCK TABLES accounts_country WRITE;
/*!40000 ALTER TABLE accounts_country DISABLE KEYS */;
INSERT INTO accounts_country VALUES (1,'România','973'),(2,'Franța','978'),(3,'Germania','979'),(6,'Marea Britanie','243'),(7,'Spania','129'),(8,'Italia','891'),(9,'USA','675'),(10,'Brazilia','445'),(11,'Canada','225');
/*!40000 ALTER TABLE accounts_country ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_customuser`
--

DROP TABLE IF EXISTS accounts_customuser;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_customuser (
  id bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  last_login datetime(6) DEFAULT NULL,
  is_superuser tinyint(1) NOT NULL,
  username varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  first_name varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  last_name varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  email varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  is_staff tinyint(1) NOT NULL,
  is_active tinyint(1) NOT NULL,
  date_joined datetime(6) NOT NULL,
  `role` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY username (username)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_customuser`
--

LOCK TABLES accounts_customuser WRITE;
/*!40000 ALTER TABLE accounts_customuser DISABLE KEYS */;
INSERT INTO accounts_customuser VALUES (1,'pbkdf2_sha256$1000000$LxfjRuTZL450Puu6DUGcK0$3geXwQaqHGc1teLtrBBn12GUXZpp+KpsPtfachzFvHQ=','2025-09-27 14:42:48.593427',1,'Admin','','','mirelamirei@yahoo.com',1,1,'2025-09-12 16:25:57.000000','admin'),(2,'pbkdf2_sha256$1000000$XSOOwdTQvDw5XjTLzmK5ni$5zWjZ8kLkWVC/Kn4HzzWx+hyAIxjf9/J89MjDB+TXIo=','2025-09-26 21:17:02.829871',0,'mirela_23','','','',0,1,'2025-09-19 15:14:32.709761','auditor'),(3,'pbkdf2_sha256$1000000$swOF3AxHe4N3ib3AeHjMAm$Mknn0Gtku4MAez+uUF/10qoj8Ocm9xgole1sD5njaek=','2025-09-24 17:32:46.654508',0,'mirela','','','mirelamirei123@yahoo.com',0,1,'2025-09-19 17:04:57.645533','basic'),(4,'pbkdf2_sha256$1000000$2HXsafBlbbaTxL5ONoPQHi$F6lTGPpf6EbWq3RoNIPn5Db7r+LTfMLds3gaYbvsNUM=','2025-09-27 13:50:18.758241',0,'Alina','','','alina12@tahoo.com',0,1,'2025-09-27 09:27:57.543769','basic'),(5,'pbkdf2_sha256$1000000$kNHnRw3YrgkqJqmRp4HBTi$CdGvgziy9VFnTlPgbts4sGDhj/WleILRpln03VgiWhI=','2025-09-27 14:36:45.666521',0,'Mihai','','','',0,1,'2025-09-27 14:26:27.678657','auditor');
/*!40000 ALTER TABLE accounts_customuser ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_customuser_groups`
--

DROP TABLE IF EXISTS accounts_customuser_groups;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_customuser_groups (
  id bigint NOT NULL AUTO_INCREMENT,
  customuser_id bigint NOT NULL,
  group_id int NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY accounts_customuser_groups_customuser_id_group_id_c074bdcb_uniq (customuser_id,group_id),
  KEY accounts_customuser_groups_group_id_86ba5f9e_fk_auth_group_id (group_id),
  CONSTRAINT accounts_customuser__customuser_id_bc55088e_fk_accounts_ FOREIGN KEY (customuser_id) REFERENCES accounts_customuser (id),
  CONSTRAINT accounts_customuser_groups_group_id_86ba5f9e_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES auth_group (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_customuser_groups`
--

LOCK TABLES accounts_customuser_groups WRITE;
/*!40000 ALTER TABLE accounts_customuser_groups DISABLE KEYS */;
/*!40000 ALTER TABLE accounts_customuser_groups ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_customuser_user_permissions`
--

DROP TABLE IF EXISTS accounts_customuser_user_permissions;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_customuser_user_permissions (
  id bigint NOT NULL AUTO_INCREMENT,
  customuser_id bigint NOT NULL,
  permission_id int NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY accounts_customuser_user_customuser_id_permission_9632a709_uniq (customuser_id,permission_id),
  KEY accounts_customuser__permission_id_aea3d0e5_fk_auth_perm (permission_id),
  CONSTRAINT accounts_customuser__customuser_id_0deaefae_fk_accounts_ FOREIGN KEY (customuser_id) REFERENCES accounts_customuser (id),
  CONSTRAINT accounts_customuser__permission_id_aea3d0e5_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES auth_permission (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_customuser_user_permissions`
--

LOCK TABLES accounts_customuser_user_permissions WRITE;
/*!40000 ALTER TABLE accounts_customuser_user_permissions DISABLE KEYS */;
/*!40000 ALTER TABLE accounts_customuser_user_permissions ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_genre`
--

DROP TABLE IF EXISTS accounts_genre;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE accounts_genre (
  id int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_genre`
--

LOCK TABLES accounts_genre WRITE;
/*!40000 ALTER TABLE accounts_genre DISABLE KEYS */;
INSERT INTO accounts_genre VALUES (7,'Dragoste'),(6,'Dramă'),(5,'Fantasy'),(10,'Ficțiune'),(8,'Nuvelă'),(2,'Poezie'),(1,'Roman'),(4,'Științific');
/*!40000 ALTER TABLE accounts_genre ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS auth_group;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE auth_group (
  id int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES auth_group WRITE;
/*!40000 ALTER TABLE auth_group DISABLE KEYS */;
/*!40000 ALTER TABLE auth_group ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS auth_group_permissions;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE auth_group_permissions (
  id bigint NOT NULL AUTO_INCREMENT,
  group_id int NOT NULL,
  permission_id int NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY auth_group_permissions_group_id_permission_id_0cd325b0_uniq (group_id,permission_id),
  KEY auth_group_permissio_permission_id_84c5c92e_fk_auth_perm (permission_id),
  CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES auth_permission (id),
  CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES auth_group (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES auth_group_permissions WRITE;
/*!40000 ALTER TABLE auth_group_permissions DISABLE KEYS */;
/*!40000 ALTER TABLE auth_group_permissions ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS auth_permission;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE auth_permission (
  id int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  content_type_id int NOT NULL,
  codename varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY auth_permission_content_type_id_codename_01ab375a_uniq (content_type_id,codename),
  CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES django_content_type (id)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES auth_permission WRITE;
/*!40000 ALTER TABLE auth_permission DISABLE KEYS */;
INSERT INTO auth_permission VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add country',6,'add_country'),(22,'Can change country',6,'change_country'),(23,'Can delete country',6,'delete_country'),(24,'Can view country',6,'view_country'),(25,'Can add genre',7,'add_genre'),(26,'Can change genre',7,'change_genre'),(27,'Can delete genre',7,'delete_genre'),(28,'Can view genre',7,'view_genre'),(29,'Can add user',8,'add_customuser'),(30,'Can change user',8,'change_customuser'),(31,'Can delete user',8,'delete_customuser'),(32,'Can view user',8,'view_customuser'),(33,'Can add author',9,'add_author'),(34,'Can change author',9,'change_author'),(35,'Can delete author',9,'delete_author'),(36,'Can view author',9,'view_author'),(37,'Can add book',10,'add_book'),(38,'Can change book',10,'change_book'),(39,'Can delete book',10,'delete_book'),(40,'Can view book',10,'view_book'),(41,'Can add action log',11,'add_actionlog'),(42,'Can change action log',11,'change_actionlog'),(43,'Can delete action log',11,'delete_actionlog'),(44,'Can view action log',11,'view_actionlog');
/*!40000 ALTER TABLE auth_permission ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS django_admin_log;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE django_admin_log (
  id int NOT NULL AUTO_INCREMENT,
  action_time datetime(6) NOT NULL,
  object_id longtext COLLATE utf8mb4_unicode_ci,
  object_repr varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  action_flag smallint unsigned NOT NULL,
  change_message longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  content_type_id int DEFAULT NULL,
  user_id bigint NOT NULL,
  PRIMARY KEY (id),
  KEY django_admin_log_content_type_id_c4bce8eb_fk_django_co (content_type_id),
  KEY django_admin_log_user_id_c564eba6_fk_accounts_customuser_id (user_id),
  CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES django_content_type (id),
  CONSTRAINT django_admin_log_user_id_c564eba6_fk_accounts_customuser_id FOREIGN KEY (user_id) REFERENCES accounts_customuser (id),
  CONSTRAINT django_admin_log_chk_1 CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES django_admin_log WRITE;
/*!40000 ALTER TABLE django_admin_log DISABLE KEYS */;
INSERT INTO django_admin_log VALUES (1,'2025-09-17 15:12:40.474649','7','test (9799787419282)',2,'[{\"changed\": {\"fields\": [\"Authors\"]}}]',10,1),(2,'2025-09-18 14:31:11.060813','5','cdv vcv (Franța)',1,'[{\"added\": {}}]',9,1),(3,'2025-09-18 14:32:04.156317','6','c c c cc (Franța)',1,'[{\"added\": {}}]',9,1),(4,'2025-09-18 15:04:48.209937','1','Admin (admin)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(5,'2025-09-18 15:08:52.722123','1','Admin (basic)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(6,'2025-09-19 15:12:14.243000','1','Admin (auditor)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(7,'2025-09-19 15:13:25.244484','14','Book object (14)',1,'[{\"added\": {}}]',10,1),(8,'2025-09-19 15:14:33.871435','2','mirela_23 (auditor)',1,'[{\"added\": {}}]',8,1),(9,'2025-09-19 15:15:15.297015','1','Admin (admin)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(10,'2025-09-19 15:17:13.363263','1','Admin (auditor)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(11,'2025-09-19 16:18:26.703638','3','Admin (auditor) - A adăugat autorul jbf lknfh at 2025-09-19 15:16:31.997791+00:00',3,'',11,1),(12,'2025-09-19 16:18:32.214852','2','Admin (auditor) - A căutat în cărți: \'s\' at 2025-09-19 15:12:18.606594+00:00',3,'',11,1),(13,'2025-09-19 16:18:36.407984','1','Admin (auditor) - A căutat în cărți: \'s\' at 2025-09-19 15:11:40.983736+00:00',3,'',11,1),(14,'2025-09-19 16:20:03.165235','1','Admin (admin)',2,'[{\"changed\": {\"fields\": [\"Role\"]}}]',8,1),(15,'2025-09-24 14:03:14.679308','23','Book object (23)',3,'',10,1),(16,'2025-09-24 14:03:14.679308','22','Book object (22)',3,'',10,1),(17,'2025-09-24 14:03:14.680249','21','Book object (21)',3,'',10,1),(18,'2025-09-24 14:03:14.680249','20','Book object (20)',3,'',10,1),(19,'2025-09-24 14:03:14.680249','19','Book object (19)',3,'',10,1),(20,'2025-09-24 14:03:14.680249','18','Book object (18)',3,'',10,1),(21,'2025-09-24 14:03:14.680249','16','Book object (16)',3,'',10,1),(22,'2025-09-26 19:43:54.767665','6','Dramă',1,'[{\"added\": {}}]',7,1),(23,'2025-09-26 19:44:28.141060','7','Dragoste',1,'[{\"added\": {}}]',7,1),(24,'2025-09-26 19:45:00.923791','12','nasa ion (SUA)',3,'',9,1),(25,'2025-09-26 19:45:18.693070','22','ffff fff (Germania)',3,'',9,1),(26,'2025-09-26 19:45:18.693070','21','bbb bbbbb (Franța)',3,'',9,1),(27,'2025-09-26 19:45:18.693070','20','nnn nn (Franța)',3,'',9,1),(28,'2025-09-26 19:45:18.693070','17','ccfc ddd (Franța)',3,'',9,1),(29,'2025-09-26 19:45:18.693070','14','bb bbb (Germania)',3,'',9,1),(30,'2025-09-26 19:45:18.693070','13','aut vv (Marea Britanie)',3,'',9,1),(31,'2025-09-26 19:45:18.693070','9','cdcf n dc n (Franța)',3,'',9,1),(32,'2025-09-26 19:45:18.693070','8','cdcf n dc n (Franța)',3,'',9,1),(33,'2025-09-26 19:45:18.693070','7','jbf lknfh (România)',3,'',9,1),(34,'2025-09-26 19:45:34.224645','34','Book object (34)',3,'',10,1),(35,'2025-09-26 19:45:34.224645','33','Book object (33)',3,'',10,1),(36,'2025-09-26 19:45:34.224645','32','Book object (32)',3,'',10,1),(37,'2025-09-26 19:45:34.224645','31','Book object (31)',3,'',10,1),(38,'2025-09-26 19:45:34.224645','30','Book object (30)',3,'',10,1),(39,'2025-09-26 19:45:45.909734','5','Marea Britanie (1)',3,'',6,1),(40,'2025-09-26 19:45:45.909734','4','SUA (0)',3,'',6,1),(41,'2025-09-26 19:46:16.003917','6','Marea Britanie (243)',1,'[{\"added\": {}}]',6,1),(42,'2025-09-26 19:46:40.287126','7','Spania (129)',1,'[{\"added\": {}}]',6,1),(43,'2025-09-26 19:46:49.808086','8','Italia (891)',1,'[{\"added\": {}}]',6,1),(44,'2025-09-26 19:48:06.699365','108','mirela_23 (auditor) - search at 2025-09-26 16:10:40.199385+00:00',3,'',11,1),(45,'2025-09-26 19:48:06.699365','107','mirela_23 (auditor) - login at 2025-09-26 16:10:00.957722+00:00',3,'',11,1),(46,'2025-09-26 19:48:06.699365','106','Admin (admin) - logout at 2025-09-26 16:09:46.196983+00:00',3,'',11,1),(47,'2025-09-26 19:48:06.699365','105','Admin (admin) - view at 2025-09-24 19:09:44.710520+00:00',3,'',11,1),(48,'2025-09-26 19:48:06.699365','104','Admin (admin) - add at 2025-09-24 19:09:23.323913+00:00',3,'',11,1),(49,'2025-09-26 19:48:06.699365','103','Admin (admin) - add at 2025-09-24 19:08:48.829776+00:00',3,'',11,1),(50,'2025-09-26 19:48:06.699365','102','Admin (admin) - add at 2025-09-24 19:08:16.973956+00:00',3,'',11,1),(51,'2025-09-26 19:48:06.699365','101','Admin (admin) - delete at 2025-09-24 18:58:39.540820+00:00',3,'',11,1),(52,'2025-09-26 19:48:06.699365','100','Admin (admin) - add at 2025-09-24 18:43:29.132423+00:00',3,'',11,1),(53,'2025-09-26 19:48:06.699365','99','Admin (admin) - login at 2025-09-24 18:42:54.648776+00:00',3,'',11,1),(54,'2025-09-26 19:48:06.699365','98','Admin (admin) - logout at 2025-09-24 18:42:44.777149+00:00',3,'',11,1),(55,'2025-09-26 19:48:06.699365','97','Admin (admin) - add at 2025-09-24 18:02:49.046200+00:00',3,'',11,1),(56,'2025-09-26 19:48:06.699365','96','Admin (admin) - login at 2025-09-24 17:50:23.699739+00:00',3,'',11,1),(57,'2025-09-26 19:48:06.699365','95','Admin (admin) - login at 2025-09-24 17:49:19.189967+00:00',3,'',11,1),(58,'2025-09-26 19:48:06.699365','94','mirela_23 (auditor) - logout at 2025-09-24 17:49:14.421623+00:00',3,'',11,1),(59,'2025-09-26 19:48:06.699365','93','mirela_23 (auditor) - login at 2025-09-24 17:48:33.974663+00:00',3,'',11,1),(60,'2025-09-26 19:48:06.699365','92','Admin (admin) - logout at 2025-09-24 17:48:18.450002+00:00',3,'',11,1),(61,'2025-09-26 19:48:06.699365','91','Admin (admin) - delete at 2025-09-24 17:48:16.713955+00:00',3,'',11,1),(62,'2025-09-26 19:48:06.699365','90','Admin (admin) - delete at 2025-09-24 17:48:16.709955+00:00',3,'',11,1),(63,'2025-09-26 19:48:06.699365','89','Admin (admin) - delete at 2025-09-24 17:48:11.400297+00:00',3,'',11,1),(64,'2025-09-26 19:48:06.699365','88','Admin (admin) - delete at 2025-09-24 17:48:08.797463+00:00',3,'',11,1),(65,'2025-09-26 19:48:06.699365','87','Admin (admin) - delete at 2025-09-24 17:45:45.557150+00:00',3,'',11,1),(66,'2025-09-26 19:48:06.699365','86','Admin (admin) - delete at 2025-09-24 17:45:11.735242+00:00',3,'',11,1),(67,'2025-09-26 19:48:06.699365','85','Admin (admin) - delete at 2025-09-24 17:43:48.210266+00:00',3,'',11,1),(68,'2025-09-26 19:48:06.699365','84','Admin (admin) - delete at 2025-09-24 17:42:15.686415+00:00',3,'',11,1),(69,'2025-09-26 19:48:06.699365','83','Admin (admin) - delete at 2025-09-24 17:41:56.297394+00:00',3,'',11,1),(70,'2025-09-26 19:48:06.699365','82','Admin (admin) - login at 2025-09-24 17:34:02.199600+00:00',3,'',11,1),(71,'2025-09-26 19:48:06.699365','81','mirela (basic) - logout at 2025-09-24 17:33:50.708845+00:00',3,'',11,1),(72,'2025-09-26 19:48:06.699365','80','mirela (basic) - login at 2025-09-24 17:32:46.657520+00:00',3,'',11,1),(73,'2025-09-26 19:48:06.699365','79','mirela_23 (auditor) - logout at 2025-09-24 17:32:30.107543+00:00',3,'',11,1),(74,'2025-09-26 19:48:06.699365','78','mirela_23 (auditor) - login at 2025-09-24 17:31:24.592242+00:00',3,'',11,1),(75,'2025-09-26 19:48:06.699365','77','Admin (admin) - logout at 2025-09-24 17:31:02.519567+00:00',3,'',11,1),(76,'2025-09-26 19:48:06.699365','76','Admin (admin) - delete at 2025-09-24 17:30:28.073239+00:00',3,'',11,1),(77,'2025-09-26 19:48:06.699365','75','Admin (admin) - add at 2025-09-24 17:30:05.178411+00:00',3,'',11,1),(78,'2025-09-26 19:48:06.699365','74','Admin (admin) - delete at 2025-09-24 17:28:34.213814+00:00',3,'',11,1),(79,'2025-09-26 19:48:06.699365','73','Admin (admin) - delete at 2025-09-24 17:28:11.714127+00:00',3,'',11,1),(80,'2025-09-26 19:48:06.699365','72','Admin (admin) - delete at 2025-09-24 17:27:31.644336+00:00',3,'',11,1),(81,'2025-09-26 19:48:06.699365','71','Admin (admin) - delete at 2025-09-24 17:27:11.218070+00:00',3,'',11,1),(82,'2025-09-26 19:48:06.699365','70','Admin (admin) - update at 2025-09-24 17:26:16.952013+00:00',3,'',11,1),(83,'2025-09-26 19:48:06.699365','69','Admin (admin) - view at 2025-09-24 17:26:10.928987+00:00',3,'',11,1),(84,'2025-09-26 19:48:06.699365','68','Admin (admin) - add at 2025-09-24 17:23:47.064998+00:00',3,'',11,1),(85,'2025-09-26 19:48:06.699365','67','Admin (admin) - delete at 2025-09-24 17:23:01.097010+00:00',3,'',11,1),(86,'2025-09-26 19:48:06.699365','66','Admin (admin) - add at 2025-09-24 14:09:28.810185+00:00',3,'',11,1),(87,'2025-09-26 19:48:06.699365','65','Admin (admin) - add at 2025-09-24 14:05:53.495256+00:00',3,'',11,1),(88,'2025-09-26 19:48:06.699365','64','Admin (admin) - add at 2025-09-24 14:05:26.419098+00:00',3,'',11,1),(89,'2025-09-26 19:48:06.699365','63','Admin (admin) - add at 2025-09-24 14:05:02.607276+00:00',3,'',11,1),(90,'2025-09-26 19:48:06.699365','62','Admin (admin) - add at 2025-09-24 13:57:43.199464+00:00',3,'',11,1),(91,'2025-09-26 19:48:06.699365','61','Admin (admin) - add at 2025-09-24 13:57:27.890366+00:00',3,'',11,1),(92,'2025-09-26 19:48:06.699365','60','Admin (admin) - add at 2025-09-24 13:57:14.627345+00:00',3,'',11,1),(93,'2025-09-26 19:48:06.699365','59','Admin (admin) - add at 2025-09-24 13:56:45.007497+00:00',3,'',11,1),(94,'2025-09-26 19:48:06.699365','58','Admin (admin) - add at 2025-09-24 13:49:19.422558+00:00',3,'',11,1),(95,'2025-09-26 19:48:06.699365','57','Admin (admin) - add at 2025-09-24 13:48:57.165755+00:00',3,'',11,1),(96,'2025-09-26 19:48:06.699365','56','Admin (admin) - delete at 2025-09-24 13:48:39.839952+00:00',3,'',11,1),(97,'2025-09-26 19:48:06.699365','55','Admin (admin) - add at 2025-09-24 13:45:52.407870+00:00',3,'',11,1),(98,'2025-09-26 19:48:06.699365','54','Admin (admin) - add at 2025-09-24 13:45:06.550233+00:00',3,'',11,1),(99,'2025-09-26 19:48:06.699365','53','Admin (admin) - add at 2025-09-24 13:44:26.000215+00:00',3,'',11,1),(100,'2025-09-26 19:48:06.699365','52','Admin (admin) - add at 2025-09-24 13:43:36.379627+00:00',3,'',11,1),(101,'2025-09-26 19:48:06.699365','51','Admin (admin) - add at 2025-09-24 13:43:04.772145+00:00',3,'',11,1),(102,'2025-09-26 19:48:06.699365','50','Admin (admin) - search at 2025-09-24 13:42:46.971647+00:00',3,'',11,1),(103,'2025-09-26 19:48:06.699365','49','Admin (admin) - search at 2025-09-24 13:42:11.214037+00:00',3,'',11,1),(104,'2025-09-26 19:48:06.700407','48','Admin (admin) - delete at 2025-09-24 13:41:56.404968+00:00',3,'',11,1),(105,'2025-09-26 19:48:06.700407','47','Admin (admin) - update at 2025-09-24 13:41:52.226374+00:00',3,'',11,1),(106,'2025-09-26 19:48:06.700407','46','Admin (admin) - view at 2025-09-24 13:41:44.460391+00:00',3,'',11,1),(107,'2025-09-26 19:48:06.700407','45','Admin (admin) - update at 2025-09-24 13:40:23.801452+00:00',3,'',11,1),(108,'2025-09-26 19:48:06.700407','44','Admin (admin) - add at 2025-09-24 13:25:45.827543+00:00',3,'',11,1),(109,'2025-09-26 19:48:06.700407','43','Admin (admin) - delete at 2025-09-24 13:12:39.619346+00:00',3,'',11,1),(110,'2025-09-26 19:48:06.700407','42','Admin (admin) - add at 2025-09-24 13:12:09.906782+00:00',3,'',11,1),(111,'2025-09-26 19:48:06.700407','41','Admin (admin) - update at 2025-09-22 16:00:26.608149+00:00',3,'',11,1),(112,'2025-09-26 19:48:06.700407','40','Admin (admin) - update at 2025-09-22 16:00:12.086476+00:00',3,'',11,1),(113,'2025-09-26 19:48:06.700407','39','Admin (admin) - update at 2025-09-22 16:00:02.486970+00:00',3,'',11,1),(114,'2025-09-26 19:48:06.700407','38','Admin (admin) - add at 2025-09-22 15:44:35.685317+00:00',3,'',11,1),(115,'2025-09-26 19:48:06.700407','37','Admin (admin) - delete at 2025-09-22 15:16:24.641035+00:00',3,'',11,1),(116,'2025-09-26 19:48:06.700407','36','Admin (admin) - login at 2025-09-22 15:15:38.919048+00:00',3,'',11,1),(117,'2025-09-26 19:48:06.700407','35','mirela_23 (auditor) - logout at 2025-09-22 15:15:29.817221+00:00',3,'',11,1),(118,'2025-09-26 19:48:06.700407','34','mirela_23 (auditor) - login at 2025-09-19 18:54:52.066967+00:00',3,'',11,1),(119,'2025-09-26 19:48:06.700407','33','mirela (basic) - logout at 2025-09-19 18:54:42.161396+00:00',3,'',11,1),(120,'2025-09-26 19:48:06.700407','32','mirela (basic) - login at 2025-09-19 18:54:35.227929+00:00',3,'',11,1),(121,'2025-09-26 19:48:06.700407','31','Admin (admin) - logout at 2025-09-19 18:54:17.445502+00:00',3,'',11,1),(122,'2025-09-26 19:48:06.700407','30','Admin (admin) - login at 2025-09-19 18:44:54.540025+00:00',3,'',11,1),(123,'2025-09-26 19:48:06.700407','29','Admin (admin) - logout at 2025-09-19 18:44:51.224944+00:00',3,'',11,1),(124,'2025-09-26 19:48:06.700407','28','Admin (admin) - login at 2025-09-19 18:44:12.974264+00:00',3,'',11,1),(125,'2025-09-26 19:48:06.700407','27','Admin (admin) - logout at 2025-09-19 18:43:25.636182+00:00',3,'',11,1),(126,'2025-09-26 19:48:06.700407','26','Admin (admin) - logout at 2025-09-19 18:35:46.780189+00:00',3,'',11,1),(127,'2025-09-26 19:48:06.700407','25','Admin (admin) - logout at 2025-09-19 18:35:30.168555+00:00',3,'',11,1),(128,'2025-09-26 19:48:06.700407','24','Admin (admin) - logout at 2025-09-19 18:35:02.350514+00:00',3,'',11,1),(129,'2025-09-26 19:48:06.700407','23','Admin (admin) - logout at 2025-09-19 18:23:41.788236+00:00',3,'',11,1),(130,'2025-09-26 19:48:06.700407','22','Admin (admin) - logout at 2025-09-19 17:41:30.293708+00:00',3,'',11,1),(131,'2025-09-26 19:48:06.700407','21','Admin (admin) - logout at 2025-09-19 17:39:36.228665+00:00',3,'',11,1),(132,'2025-09-26 19:48:06.700407','20','mirela (basic) - logout at 2025-09-19 17:39:12.646658+00:00',3,'',11,1),(133,'2025-09-26 19:48:06.700407','19','mirela (basic) - logout at 2025-09-19 17:38:33.146400+00:00',3,'',11,1),(134,'2025-09-26 19:48:06.700407','18','mirela (basic) - logout at 2025-09-19 17:33:44.585839+00:00',3,'',11,1),(135,'2025-09-26 21:39:00.876023','9','USA (675)',1,'[{\"added\": {}}]',6,1),(136,'2025-09-27 14:13:52.616222','8','Nuvelă',1,'[{\"added\": {}}]',7,1),(137,'2025-09-27 14:15:30.018359','42','Book object (42)',1,'[{\"added\": {}}]',10,1),(138,'2025-09-27 14:26:28.478514','5','Mihai (auditor)',1,'[{\"added\": {}}]',8,1),(139,'2025-09-27 14:35:54.139967','156','Alina (basic) - search at 2025-09-27 14:10:03.628352+00:00',3,'',11,1),(140,'2025-09-27 14:35:54.139967','155','Alina (basic) - search at 2025-09-27 14:09:57.074361+00:00',3,'',11,1),(141,'2025-09-27 14:35:54.139967','153','Alina (basic) - search at 2025-09-27 14:06:08.191834+00:00',3,'',11,1),(142,'2025-09-27 14:35:54.139967','152','Alina (basic) - search at 2025-09-27 14:06:07.142830+00:00',3,'',11,1),(143,'2025-09-27 15:10:28.047424','3','Ficțiune',3,'',7,1),(144,'2025-09-27 15:11:33.582831','9','Ficțiune',1,'[{\"added\": {}}]',7,1),(145,'2025-09-27 15:22:16.628675','9','Ficțiune',3,'',7,1),(146,'2025-09-27 15:23:32.829971','10','Ficțiune',1,'[{\"added\": {}}]',7,1),(147,'2025-09-27 15:23:54.111496','10','Brazilia (445)',1,'[{\"added\": {}}]',6,1),(148,'2025-09-27 15:44:54.321291','11','Canada (225)',1,'[{\"added\": {}}]',6,1);
/*!40000 ALTER TABLE django_admin_log ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS django_content_type;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE django_content_type (
  id int NOT NULL AUTO_INCREMENT,
  app_label varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  model varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY django_content_type_app_label_model_76bd3d3b_uniq (app_label,model)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES django_content_type WRITE;
/*!40000 ALTER TABLE django_content_type DISABLE KEYS */;
INSERT INTO django_content_type VALUES (11,'accounts','actionlog'),(9,'accounts','author'),(10,'accounts','book'),(6,'accounts','country'),(8,'accounts','customuser'),(7,'accounts','genre'),(1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'contenttypes','contenttype'),(5,'sessions','session');
/*!40000 ALTER TABLE django_content_type ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS django_migrations;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE django_migrations (
  id bigint NOT NULL AUTO_INCREMENT,
  app varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  applied datetime(6) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES django_migrations WRITE;
/*!40000 ALTER TABLE django_migrations DISABLE KEYS */;
INSERT INTO django_migrations VALUES (1,'contenttypes','0001_initial','2025-09-12 16:25:13.567717'),(2,'contenttypes','0002_remove_content_type_name','2025-09-12 16:25:13.662423'),(3,'auth','0001_initial','2025-09-12 16:25:13.886770'),(4,'auth','0002_alter_permission_name_max_length','2025-09-12 16:25:13.937651'),(5,'auth','0003_alter_user_email_max_length','2025-09-12 16:25:13.942697'),(6,'auth','0004_alter_user_username_opts','2025-09-12 16:25:13.946686'),(7,'auth','0005_alter_user_last_login_null','2025-09-12 16:25:13.950651'),(8,'auth','0006_require_contenttypes_0002','2025-09-12 16:25:13.953484'),(9,'auth','0007_alter_validators_add_error_messages','2025-09-12 16:25:13.957481'),(10,'auth','0008_alter_user_username_max_length','2025-09-12 16:25:13.962481'),(11,'auth','0009_alter_user_last_name_max_length','2025-09-12 16:25:13.967481'),(12,'auth','0010_alter_group_name_max_length','2025-09-12 16:25:13.978160'),(13,'auth','0011_update_proxy_permissions','2025-09-12 16:25:13.983159'),(14,'auth','0012_alter_user_first_name_max_length','2025-09-12 16:25:13.987602'),(15,'accounts','0001_initial','2025-09-12 16:25:14.649853'),(16,'accounts','0002_customuser_role_alter_customuser_groups_and_more','2025-09-12 16:25:14.716231'),(17,'admin','0001_initial','2025-09-12 16:25:14.835209'),(18,'admin','0002_logentry_remove_auto_add','2025-09-12 16:25:14.841328'),(19,'admin','0003_logentry_add_action_flag_choices','2025-09-12 16:25:14.848330'),(20,'sessions','0001_initial','2025-09-12 16:25:14.887784'),(21,'accounts','0003_rename_isbn_full_book_isbn_and_more','2025-09-17 14:29:40.905193'),(22,'accounts','0004_actionlog','2025-09-19 15:11:31.908155'),(23,'accounts','0005_actionlog_action_type','2025-09-19 16:16:03.041961'),(24,'accounts','0006_remove_actionlog_action_actionlog_details','2025-09-19 16:34:39.667718'),(25,'accounts','0007_alter_actionlog_action_type_alter_book_authors','2025-09-24 13:41:23.024815'),(26,'accounts','0008_alter_book_cover_image','2025-09-24 14:08:21.737038'),(27,'accounts','0009_alter_book_filmed','2025-09-24 17:21:35.992641');
/*!40000 ALTER TABLE django_migrations ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS django_session;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE django_session (
  session_key varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  session_data longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  expire_date datetime(6) NOT NULL,
  PRIMARY KEY (session_key),
  KEY django_session_expire_date_a5c62663 (expire_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES django_session WRITE;
/*!40000 ALTER TABLE django_session DISABLE KEYS */;
INSERT INTO django_session VALUES ('2juyg4a68852vrre4afa1mx1dzugloid','e30:1uzflr:Qi22RNifGANVRESjsHfxTCd0ysmtTgHrrcsHLIjgOms','2025-10-03 18:23:47.771967'),('88l4l2s944ra31s115snbku6z1d34vj9','e30:1uzfnV:hgJZmeehsKFgW0zL7qtKN7yZ0NIsN4f3_wthQIVlOqw','2025-10-03 18:25:29.088114'),('8i6jzqoasf7ppw9ub814hnvhi6hj1x57','.eJxVjDsOwjAQBe_iGlk48W8p6XMGa727wQHkSHFSIe4OkVJA-2bmvVTCbS1pa7KkidVFGXX63TLSQ-oO-I71Nmua67pMWe-KPmjTw8zyvB7u30HBVr41UC-ddR56w2bkDkMUNBGDEIMAGY82eM4oHFAikAMGly35MfThzOr9AfkgOLE:1ux6bM:n1rH39880fZkOrs54bDEeoOWpKNh3LvXNFXutQhicB0','2025-09-26 16:26:20.040304'),('97lm1wusbvq4bb9st3l3mwl1w24ut0ez','e30:1uzg5C:7XlBsmmyeWnAx8j-dqndswJQRROmos9yy1UHbiG4UjI','2025-10-03 18:43:46.100326'),('kt7bdhwxp2u507y2dkp12ok7dytwfdab','.eJxVjDsOwjAQBe_iGlk48W8p6XMGa727wQHkSHFSIe4OkVJA-2bmvVTCbS1pa7KkidVFGXX63TLSQ-oO-I71Nmua67pMWe-KPmjTw8zyvB7u30HBVr41UC-ddR56w2bkDkMUNBGDEIMAGY82eM4oHFAikAMGly35MfThzOr9AfkgOLE:1v1TdH:cH0iNhH3PWOqis_l6GT3bxCp5HN2GvEqRXFLf8P7XQk','2025-10-08 17:50:23.701728'),('qfqe10x57zg8mwmr8h2cm5mnellxlqhk','.eJxVjDsOwjAQBe_iGlk48W8p6XMGa727wQHkSHFSIe4OkVJA-2bmvVTCbS1pa7KkidVFGXX63TLSQ-oO-I71Nmua67pMWe-KPmjTw8zyvB7u30HBVr41UC-ddR56w2bkDkMUNBGDEIMAGY82eM4oHFAikAMGly35MfThzOr9AfkgOLE:1v2W8O:0Reme2DsTXva8ViCtImAiw3fJvmjorAzAGTDdaPo3PI','2025-10-11 14:42:48.599438'),('ymjhersijybn6fqgeo7aqydna87c1n78','e30:1uzfmQ:CbqVcgMq9i5gh9BLPmZuhE_Bjr3ZmFbUfkylFPH0-Ks','2025-10-03 18:24:22.698058'),('zjqye8nz00qqf4i27yb6curzhh3szyjs','e30:1uzg4x:848nRY_Xy3w2gewGs6vvnyFy6HcZDAJ7JvBT1L82ItY','2025-10-03 18:43:31.871064');
/*!40000 ALTER TABLE django_session ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 19:03:07
