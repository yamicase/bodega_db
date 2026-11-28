/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.14-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bodega_bd
-- ------------------------------------------------------
-- Server version	11.4.14-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `bodega_bd`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `bodega_bd` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `bodega_bd`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',3,'add_permission'),
(6,'Can change permission',3,'change_permission'),
(7,'Can delete permission',3,'delete_permission'),
(8,'Can view permission',3,'view_permission'),
(9,'Can add group',2,'add_group'),
(10,'Can change group',2,'change_group'),
(11,'Can delete group',2,'delete_group'),
(12,'Can view group',2,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add categoria',7,'add_categoria'),
(26,'Can change categoria',7,'change_categoria'),
(27,'Can delete categoria',7,'delete_categoria'),
(28,'Can view categoria',7,'view_categoria'),
(29,'Can add cliente',8,'add_cliente'),
(30,'Can change cliente',8,'change_cliente'),
(31,'Can delete cliente',8,'delete_cliente'),
(32,'Can view cliente',8,'view_cliente'),
(33,'Can add descuento temporal',10,'add_descuentotemporal'),
(34,'Can change descuento temporal',10,'change_descuentotemporal'),
(35,'Can delete descuento temporal',10,'delete_descuentotemporal'),
(36,'Can view descuento temporal',10,'view_descuentotemporal'),
(37,'Can add empleado',12,'add_empleado'),
(38,'Can change empleado',12,'change_empleado'),
(39,'Can delete empleado',12,'delete_empleado'),
(40,'Can view empleado',12,'view_empleado'),
(41,'Can add menu',15,'add_menu'),
(42,'Can change menu',15,'change_menu'),
(43,'Can delete menu',15,'delete_menu'),
(44,'Can view menu',15,'view_menu'),
(45,'Can add proveedor',19,'add_proveedor'),
(46,'Can change proveedor',19,'change_proveedor'),
(47,'Can delete proveedor',19,'delete_proveedor'),
(48,'Can view proveedor',19,'view_proveedor'),
(49,'Can add salida',21,'add_salida'),
(50,'Can change salida',21,'change_salida'),
(51,'Can delete salida',21,'delete_salida'),
(52,'Can view salida',21,'view_salida'),
(53,'Can add usuario',22,'add_usuario'),
(54,'Can change usuario',22,'change_usuario'),
(55,'Can delete usuario',22,'delete_usuario'),
(56,'Can view usuario',22,'view_usuario'),
(57,'Can add pedido',16,'add_pedido'),
(58,'Can change pedido',16,'change_pedido'),
(59,'Can delete pedido',16,'delete_pedido'),
(60,'Can view pedido',16,'view_pedido'),
(61,'Can add detalle pedido',11,'add_detallepedido'),
(62,'Can change detalle pedido',11,'change_detallepedido'),
(63,'Can delete detalle pedido',11,'delete_detallepedido'),
(64,'Can view detalle pedido',11,'view_detallepedido'),
(65,'Can add producto',17,'add_producto'),
(66,'Can change producto',17,'change_producto'),
(67,'Can delete producto',17,'delete_producto'),
(68,'Can view producto',17,'view_producto'),
(69,'Can add descuento por volumen',9,'add_descuentoporvolumen'),
(70,'Can change descuento por volumen',9,'change_descuentoporvolumen'),
(71,'Can delete descuento por volumen',9,'delete_descuentoporvolumen'),
(72,'Can view descuento por volumen',9,'view_descuentoporvolumen'),
(73,'Can add promocion',18,'add_promocion'),
(74,'Can change promocion',18,'change_promocion'),
(75,'Can delete promocion',18,'delete_promocion'),
(76,'Can view promocion',18,'view_promocion'),
(77,'Can add entrada',13,'add_entrada'),
(78,'Can change entrada',13,'change_entrada'),
(79,'Can delete entrada',13,'delete_entrada'),
(80,'Can view entrada',13,'view_entrada'),
(81,'Can add reserva',20,'add_reserva'),
(82,'Can change reserva',20,'change_reserva'),
(83,'Can delete reserva',20,'delete_reserva'),
(84,'Can view reserva',20,'view_reserva'),
(85,'Can add factura',14,'add_factura'),
(86,'Can change factura',14,'change_factura'),
(87,'Can delete factura',14,'delete_factura'),
(88,'Can view factura',14,'view_factura');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES
(1,'pbkdf2_sha256$1500000$tZzVijEBXlUnn9dqwd3u3U$hNcDII89bi0GQCij4AxiBGZt0gCfPGsMgSSLqSz/3Fg=','2026-11-28 20:16:55.878895',1,'admin','Jorge','Quispe Huamán','jorge.quispe@mibodega.pe',1,1,'2026-11-28 19:14:38.455436'),
(2,'pbkdf2_sha256$1500000$gFN6QzQ1xUMbv5snDJnenJ$1KcAv6IQ3fNgoOb/JBpyJC24gH0SEpa32EAEd8KR99Y=','2026-11-28 20:07:59.291414',0,'cajero','Carlos','Mendoza Ríos','carlos.mendoza@mibodega.pe',0,1,'2026-11-28 20:06:08.392368'),
(3,'pbkdf2_sha256$1500000$2ovvMt7lxaukuHyIkDb53I$5ytAkWxbvG2vBBKpJCDtWDmuSzPlOf4RtN10XlnjJtg=',NULL,0,'almacen','Lucía','Paredes Soto','lucia.paredes@mibodega.pe',0,1,'2026-11-28 20:06:09.101150'),
(4,'pbkdf2_sha256$1500000$m7fPoO1b7qgy5KJRuT3vhw$mZFYiLeV8uijpmh7vZKbkX7vLa7hOSuIz7DHurNVgcg=',NULL,0,'rosa','Rosa','Gutiérrez Vargas','rosa.gutierrez@mibodega.pe',0,1,'2026-11-28 20:46:25.847333'),
(5,'pbkdf2_sha256$1500000$iG0ZNPsDa4cHam9L1hVaTC$+jpfESsfkEwjsIn5p1Sghy9Hygnlt2jNvPAcGE/F6do=',NULL,0,'diego','Diego','Salazar Quispe','diego.salazar@mibodega.pe',0,1,'2026-11-28 20:46:26.490263');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(1,'admin','logentry'),
(2,'auth','group'),
(3,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(7,'inventarios','categoria'),
(8,'inventarios','cliente'),
(9,'inventarios','descuentoporvolumen'),
(10,'inventarios','descuentotemporal'),
(11,'inventarios','detallepedido'),
(12,'inventarios','empleado'),
(13,'inventarios','entrada'),
(14,'inventarios','factura'),
(15,'inventarios','menu'),
(16,'inventarios','pedido'),
(17,'inventarios','producto'),
(18,'inventarios','promocion'),
(19,'inventarios','proveedor'),
(20,'inventarios','reserva'),
(21,'inventarios','salida'),
(22,'inventarios','usuario'),
(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-11-28 19:14:36.139587'),
(2,'auth','0001_initial','2026-11-28 19:14:36.558948'),
(3,'admin','0001_initial','2026-11-28 19:14:36.669634'),
(4,'admin','0002_logentry_remove_auto_add','2026-11-28 19:14:36.676252'),
(5,'admin','0003_logentry_add_action_flag_choices','2026-11-28 19:14:36.682187'),
(6,'contenttypes','0002_remove_content_type_name','2026-11-28 19:14:36.743954'),
(7,'auth','0002_alter_permission_name_max_length','2026-11-28 19:14:36.780294'),
(8,'auth','0003_alter_user_email_max_length','2026-11-28 19:14:36.803255'),
(9,'auth','0004_alter_user_username_opts','2026-11-28 19:14:36.809646'),
(10,'auth','0005_alter_user_last_login_null','2026-11-28 19:14:36.847102'),
(11,'auth','0006_require_contenttypes_0002','2026-11-28 19:14:36.849123'),
(12,'auth','0007_alter_validators_add_error_messages','2026-11-28 19:14:36.857005'),
(13,'auth','0008_alter_user_username_max_length','2026-11-28 19:14:36.883762'),
(14,'auth','0009_alter_user_last_name_max_length','2026-11-28 19:14:36.908863'),
(15,'auth','0010_alter_group_name_max_length','2026-11-28 19:14:36.934565'),
(16,'auth','0011_update_proxy_permissions','2026-11-28 19:14:36.941986'),
(17,'auth','0012_alter_user_first_name_max_length','2026-11-28 19:14:36.966767'),
(18,'inventarios','0001_initial','2026-11-28 19:14:37.515789'),
(19,'sessions','0001_initial','2026-11-28 19:14:37.557293'),
(20,'inventarios','0002_logica_bodega','2026-11-28 19:31:47.915397'),
(21,'inventarios','0003_alter_categoria_options_alter_cliente_options_and_more','2026-11-28 19:31:48.218752'),
(22,'inventarios','0004_producto_proveedor','2026-11-28 19:49:27.509324'),
(23,'inventarios','0005_producto_codigo_alter_categoria_nombre_and_more','2026-11-28 19:57:19.586888'),
(24,'inventarios','0006_empleado_usuario_alter_empleado_rol','2026-11-28 20:06:06.001050'),
(25,'inventarios','0007_alter_empleado_rol_alter_producto_codigo','2026-11-28 20:46:23.613358');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES
('vlcoyqllqzc46e8wemmlcvo50w5463l4','.eJxVjMsOwiAQRf-FtSE4wAAu3fcbyMAMtmrapI-V8d-1SRe6veec-1KZtrXP2yJzHlhd1FmdfrdC9SHjDvhO423SdRrXeSh6V_RBF91NLM_r4f4d9LT03zogQLIcS20eDHoH1pVmxVgyLTohjKEFaKa4JIgSK1ePEbmCpMSg3h_Nhje8:1xXOqt:yHJsuxmPMvVboGdgD1oWO7IYOnBK1srv6ZO0qTfj8V8','2026-12-12 20:16:55.882332');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_categoria`
--

DROP TABLE IF EXISTS `inventarios_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_categoria` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_categoria_nombre_e3855221` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_categoria`
--

LOCK TABLES `inventarios_categoria` WRITE;
/*!40000 ALTER TABLE `inventarios_categoria` DISABLE KEYS */;
INSERT INTO `inventarios_categoria` VALUES
(1,'Abarrotes','Arroz, azúcar, menestras, fideos y aceites.'),
(2,'Lácteos y Huevos','Leche evaporada, yogurt, queso, mantequilla y huevos.'),
(3,'Bebidas','Aguas minerales, gaseosas, jugos y rehidratantes.'),
(4,'Snacks y Golosinas','Galletas, chocolates, piqueos y dulces.'),
(5,'Limpieza del Hogar','Detergentes, lejía, lavavajillas y desinfectantes.'),
(6,'Aseo Personal','Jabones, shampoo, pasta dental y papel higiénico.'),
(7,'Conservas y Salsas','Atún, sardinas, mayonesa, kétchup, mostaza y ajíes.'),
(8,'Desayunos y Panadería','Avena, café, infusiones, mermeladas, pan de molde y cereales.'),
(9,'Embutidos y Refrigerados','Jamón, hot dog, chorizo, queso fresco y margarina.'),
(10,'Mascotas y Bazar','Alimento para perros y gatos, pilas, velas y útiles básicos.');
/*!40000 ALTER TABLE `inventarios_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_cliente`
--

DROP TABLE IF EXISTS `inventarios_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_cliente` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_cliente_apellido_5b96d6b9` (`apellido`),
  KEY `inventarios_cliente_nombre_5385a19f` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_cliente`
--

LOCK TABLES `inventarios_cliente` WRITE;
/*!40000 ALTER TABLE `inventarios_cliente` DISABLE KEYS */;
INSERT INTO `inventarios_cliente` VALUES
(1,'María','Rojas Salazar','998877665','maria.rojas@gmail.com','Jr. Los Olivos 234, San Martín de Porres'),
(2,'Luis','Huamán Castro','987112233','luis.huaman@hotmail.com','Av. Universitaria 1420, Los Olivos'),
(3,'Ana','Vargas Pineda','976543210','ana.vargas@gmail.com','Calle Las Begonias 118, Independencia'),
(4,'Pedro','Torres Aguilar','965432189','pedro.torres@yahoo.com','Av. Perú 3110, San Martín de Porres'),
(5,'Elena','Chávez Ramos','954321987','elena.chavez@gmail.com','Jr. Áncash 845, Cercado de Lima'),
(6,'Fernando','Castillo Díaz','991122334','fcastillo@gmail.com','Av. Habich 412, SMP'),
(7,'Valeria','Morales León','992233445','valeria.ml@gmail.com','Jr. Canta Callao 890, Los Olivos'),
(8,'Ricardo','Peña Solís','993344556','rpena@hotmail.com','Av. Angélica Gamarra 1020, Los Olivos'),
(9,'Gabriela','Nuñez Prado','994455667','gnunez@gmail.com','Calle Los Sauces 145, Independencia'),
(10,'Óscar','Villanueva Cruz','995566778','ovillanueva@gmail.com','Av. Tomás Valle 650, SMP'),
(11,'Patricia','Medina Flores','996677889','pmedina@yahoo.com','Jr. Las Violetas 302, Los Olivos'),
(12,'Héctor','Ramos Cáceres','997788990','hramos@gmail.com','Av. Túpac Amaru 2140, Comas'),
(13,'Daniela','Aguilar Vega','988776655','daguilar@gmail.com','Calle San Marcos 210, SMP'),
(14,'Miguel','Palomino Reyes','987665544','mpalomino@gmail.com','Av. Izaguirre 930, Los Olivos'),
(15,'Rocío','Espinoza Lara','986554433','respinoza@hotmail.com','Jr. Puno 512, Cercado de Lima'),
(16,'César','Delgado Montes','985443322','cdelgado@gmail.com','Av. Colonial 1820, Cercado de Lima'),
(17,'Fiorella','Campos Ruiz','984332211','fcampos@gmail.com','Calle Los Cedros 408, San Miguel');
/*!40000 ALTER TABLE `inventarios_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_descuentoporvolumen`
--

DROP TABLE IF EXISTS `inventarios_descuentoporvolumen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_descuentoporvolumen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad_minima` int(10) unsigned DEFAULT NULL,
  `descuento` decimal(5,2) DEFAULT NULL,
  `producto_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_descuent_producto_id_8a4b6ba9_fk_inventari` (`producto_id`),
  CONSTRAINT `inventarios_descuent_producto_id_8a4b6ba9_fk_inventari` FOREIGN KEY (`producto_id`) REFERENCES `inventarios_producto` (`id`),
  CONSTRAINT `inventarios_descuentoporvolumen_cantidad_minima_d6f6cabc_check` CHECK (`cantidad_minima` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_descuentoporvolumen`
--

LOCK TABLES `inventarios_descuentoporvolumen` WRITE;
/*!40000 ALTER TABLE `inventarios_descuentoporvolumen` DISABLE KEYS */;
INSERT INTO `inventarios_descuentoporvolumen` VALUES
(1,12,10.00,8);
/*!40000 ALTER TABLE `inventarios_descuentoporvolumen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_descuentotemporal`
--

DROP TABLE IF EXISTS `inventarios_descuentotemporal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_descuentotemporal` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `descuento` decimal(5,2) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_descuentotemporal`
--

LOCK TABLES `inventarios_descuentotemporal` WRITE;
/*!40000 ALTER TABLE `inventarios_descuentotemporal` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventarios_descuentotemporal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_detallepedido`
--

DROP TABLE IF EXISTS `inventarios_detallepedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_detallepedido` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad` int(10) unsigned NOT NULL CHECK (`cantidad` >= 0),
  `precio_unitario` decimal(10,2) NOT NULL,
  `pedido_id` bigint(20) NOT NULL,
  `producto_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_detallep_pedido_id_04830180_fk_inventari` (`pedido_id`),
  KEY `inventarios_detallep_producto_id_0366c05e_fk_inventari` (`producto_id`),
  CONSTRAINT `inventarios_detallep_pedido_id_04830180_fk_inventari` FOREIGN KEY (`pedido_id`) REFERENCES `inventarios_pedido` (`id`),
  CONSTRAINT `inventarios_detallep_producto_id_0366c05e_fk_inventari` FOREIGN KEY (`producto_id`) REFERENCES `inventarios_producto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=577 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_detallepedido`
--

LOCK TABLES `inventarios_detallepedido` WRITE;
/*!40000 ALTER TABLE `inventarios_detallepedido` DISABLE KEYS */;
INSERT INTO `inventarios_detallepedido` VALUES
(1,4,4.20,1,1),
(2,2,9.50,1,2),
(3,3,4.20,1,5),
(4,3,7.00,2,7),
(5,2,5.20,2,9),
(6,6,2.00,2,8),
(7,1,10.50,3,10),
(8,1,5.58,3,12),
(9,2,4.50,3,11),
(10,2,7.13,4,6),
(11,5,2.90,4,3),
(12,3,4.30,4,4),
(13,1,9.50,5,2),
(14,1,17.96,5,16),
(15,4,11.90,6,111),
(16,5,3.60,6,79),
(17,4,4.00,6,75),
(18,2,2.70,6,94),
(19,1,5.30,6,104),
(20,3,22.90,7,13),
(21,2,10.50,7,110),
(22,4,10.20,7,96),
(23,3,4.00,7,72),
(24,3,8.50,7,101),
(25,3,4.30,8,4),
(26,4,6.50,8,73),
(27,2,6.50,8,81),
(28,5,2.50,8,49),
(29,1,4.30,9,4),
(30,4,1.50,9,61),
(31,5,5.20,9,76),
(32,5,4.00,9,75),
(33,4,3.40,9,68),
(34,2,2.50,10,71),
(35,2,13.90,10,80),
(36,1,3.80,10,115),
(37,5,7.80,10,23),
(38,1,3.60,10,79),
(39,4,1.80,11,21),
(40,4,5.20,11,84),
(41,5,4.80,11,103),
(42,3,3.80,12,115),
(43,1,1.50,12,61),
(44,1,8.00,12,70),
(45,2,6.20,12,30),
(46,5,2.50,12,49),
(47,4,1.80,13,44),
(48,5,7.20,13,102),
(49,4,4.00,13,72),
(50,5,5.80,14,67),
(51,3,3.80,14,115),
(52,4,2.90,14,3),
(53,2,4.50,14,11),
(54,4,3.40,15,68),
(55,2,2.20,15,59),
(56,4,2.90,15,3),
(57,1,4.00,15,29),
(58,1,2.80,16,40),
(59,5,1.80,16,21),
(60,3,2.50,16,91),
(61,4,6.00,17,83),
(62,2,5.20,17,76),
(63,5,3.60,17,79),
(64,2,2.40,17,108),
(65,3,6.00,18,83),
(66,5,7.50,18,31),
(67,4,10.50,18,34),
(68,4,11.90,18,111),
(69,2,11.88,18,87),
(70,1,2.00,19,18),
(71,1,4.90,19,20),
(72,5,2.20,19,56),
(73,4,3.70,19,88),
(74,3,3.50,19,53),
(75,2,6.20,20,69),
(76,5,3.60,20,79),
(77,5,2.50,20,91),
(78,2,3.80,20,115),
(79,4,4.60,20,28),
(80,1,4.00,21,75),
(81,2,1.50,21,61),
(82,2,11.50,22,63),
(83,4,6.50,22,109),
(84,2,11.90,23,111),
(85,2,13.90,23,80),
(86,4,10.50,23,34),
(87,4,3.00,24,37),
(88,4,7.13,24,6),
(89,4,2.20,24,56),
(90,3,4.40,24,27),
(91,4,1.80,24,44),
(92,1,10.50,25,110),
(93,1,2.90,25,3),
(94,4,5.20,25,47),
(95,3,2.80,25,41),
(96,5,7.50,26,31),
(97,5,3.50,26,53),
(98,2,6.50,26,73),
(99,1,10.20,26,96),
(100,3,6.00,27,83),
(101,1,6.50,27,73),
(102,4,8.20,27,32),
(103,2,2.90,27,3),
(104,5,3.70,28,88),
(105,3,5.20,28,84),
(106,3,5.50,28,22),
(107,1,1.80,29,44),
(108,4,7.00,29,38),
(109,3,1.80,29,19),
(110,5,1.80,30,21),
(111,3,2.90,30,3),
(112,3,10.20,30,96),
(113,4,6.50,30,73),
(114,4,3.80,31,89),
(115,1,5.20,31,47),
(116,3,6.80,31,85),
(117,5,6.20,31,69),
(118,1,5.30,32,14),
(119,3,2.20,32,97),
(120,3,3.20,32,99),
(121,3,8.00,32,70),
(122,2,2.50,33,45),
(123,5,5.20,33,76),
(124,1,7.00,33,25),
(125,1,3.20,33,77),
(126,2,5.00,33,54),
(127,1,6.80,34,85),
(128,4,3.70,34,88),
(129,5,3.90,34,86),
(130,2,3.00,34,39),
(131,5,5.30,35,104),
(132,1,8.20,35,32),
(133,5,7.13,35,6),
(134,4,7.00,36,25),
(135,4,2.00,36,48),
(136,3,3.20,36,77),
(137,5,3.90,37,86),
(138,3,3.50,37,114),
(139,4,5.20,38,84),
(140,1,2.80,38,40),
(141,3,5.80,39,95),
(142,3,4.00,39,51),
(143,2,12.50,39,112),
(144,3,2.80,39,41),
(145,3,6.50,39,73),
(146,2,4.00,40,29),
(147,4,7.50,40,31),
(148,1,5.20,40,84),
(149,3,1.50,40,52),
(150,5,2.50,41,17),
(151,3,3.00,41,39),
(152,2,2.20,41,59),
(153,5,3.60,42,79),
(154,5,4.10,42,24),
(155,2,5.80,42,50),
(156,5,1.80,42,62),
(157,2,3.00,43,37),
(158,2,4.10,43,24),
(159,3,2.20,43,97),
(160,3,11.88,43,87),
(161,5,7.00,44,105),
(162,4,5.20,44,84),
(163,4,22.90,44,13),
(164,5,4.40,45,27),
(165,2,2.50,45,45),
(166,3,2.20,46,59),
(167,3,1.80,46,19),
(168,4,4.00,47,72),
(169,3,5.50,47,22),
(170,5,2.70,47,94),
(171,3,2.00,47,18),
(172,2,6.50,48,73),
(173,3,13.90,48,80),
(174,3,3.80,49,115),
(175,3,3.40,49,68),
(176,4,5.50,50,55),
(177,3,3.40,50,98),
(178,2,3.00,50,92),
(179,2,3.40,50,68),
(180,2,1.50,51,52),
(181,2,7.80,51,113),
(182,4,11.88,51,87),
(183,5,1.80,51,62),
(184,4,2.50,52,45),
(185,3,2.00,52,8),
(186,3,6.50,53,73),
(187,3,2.40,53,108),
(188,5,1.80,53,21),
(189,4,8.50,54,101),
(190,5,1.50,54,52),
(191,5,5.00,54,54),
(192,2,2.90,54,3),
(193,3,22.90,55,13),
(194,2,2.00,55,8),
(195,3,6.50,55,73),
(196,2,7.50,56,64),
(197,1,5.00,56,54),
(198,3,22.90,56,13),
(199,3,7.90,56,15),
(200,1,6.50,56,109),
(201,5,2.50,57,17),
(202,1,6.50,57,73),
(203,1,7.20,57,102),
(204,2,4.00,57,29),
(205,5,3.30,58,74),
(206,5,1.20,58,60),
(207,2,4.10,59,24),
(208,4,7.13,59,6),
(209,3,4.00,59,75),
(210,3,2.70,59,94),
(211,3,2.50,59,71),
(212,2,7.00,60,38),
(213,1,7.90,60,15),
(214,4,3.70,60,88),
(215,3,4.00,60,72),
(216,2,2.50,61,71),
(217,5,2.70,61,94),
(218,1,1.50,61,61),
(219,4,3.00,61,39),
(220,5,7.50,62,64),
(221,5,3.20,62,93),
(222,3,4.30,62,4),
(223,4,2.50,62,71),
(224,5,5.60,63,106),
(225,4,7.00,63,38),
(226,1,7.20,63,82),
(227,3,2.50,64,71),
(228,4,7.20,64,82),
(229,2,8.20,64,32),
(230,5,5.20,64,47),
(231,3,12.50,64,112),
(232,5,2.70,65,94),
(233,1,9.80,65,33),
(234,1,8.20,65,32),
(235,1,8.20,66,32),
(236,2,5.80,66,67),
(237,2,4.60,66,28),
(238,4,7.13,66,6),
(239,4,3.20,67,77),
(240,2,4.30,67,4),
(241,3,6.20,67,69),
(242,2,10.20,67,96),
(243,3,3.33,68,53),
(244,3,11.88,68,87),
(245,4,6.20,69,30),
(246,2,4.60,69,28),
(247,3,3.50,69,46),
(248,2,4.00,69,43),
(249,5,3.00,69,92),
(250,4,5.80,70,95),
(251,5,7.50,70,42),
(252,5,3.00,70,37),
(253,4,5.20,70,84),
(254,2,3.20,71,99),
(255,1,8.50,71,101),
(256,2,2.50,71,91),
(257,2,7.20,71,102),
(258,3,3.70,72,88),
(259,3,2.80,72,90),
(260,3,12.50,72,112),
(261,2,4.00,73,72),
(262,5,10.50,73,34),
(263,2,5.50,73,22),
(264,3,12.50,73,112),
(265,4,6.50,74,109),
(266,4,7.00,74,38),
(267,3,10.20,74,96),
(268,5,2.50,74,17),
(269,1,2.50,75,49),
(270,1,7.90,75,15),
(271,5,2.50,75,17),
(272,4,11.88,75,87),
(273,2,7.20,76,35),
(274,1,2.50,76,45),
(275,5,7.00,77,25),
(276,5,4.10,77,24),
(277,1,7.00,77,105),
(278,3,2.00,77,18),
(279,3,7.20,78,102),
(280,4,2.80,78,40),
(281,1,1.43,78,61),
(282,4,3.50,78,46),
(283,2,2.50,78,71),
(284,4,11.88,79,87),
(285,2,1.71,79,62),
(286,4,7.50,79,64),
(287,1,7.20,79,82),
(288,5,7.00,79,25),
(289,5,2.00,80,8),
(290,1,2.40,80,108),
(291,3,8.00,80,70),
(292,5,2.20,80,97),
(293,5,3.80,81,115),
(294,2,5.20,81,47),
(295,4,11.88,81,87),
(296,4,2.00,81,18),
(297,3,1.43,82,61),
(298,2,3.80,82,26),
(299,5,2.80,82,40),
(300,3,6.20,82,30),
(301,3,4.90,82,20),
(302,1,11.50,83,63),
(303,3,4.00,83,75),
(304,3,3.90,84,86),
(305,1,7.50,84,64),
(306,2,4.90,84,20),
(307,1,4.90,85,66),
(308,5,1.80,85,44),
(309,5,3.40,86,68),
(310,3,10.50,86,110),
(311,2,4.90,86,20),
(312,5,1.43,87,52),
(313,1,2.09,87,58),
(314,3,6.50,88,73),
(315,4,6.20,88,30),
(316,3,2.60,88,65),
(317,2,7.00,89,105),
(318,5,6.50,89,109),
(319,2,7.20,90,102),
(320,4,7.20,90,35),
(321,5,10.20,90,96),
(322,1,7.80,90,113),
(323,2,5.23,90,55),
(324,5,5.20,91,84),
(325,3,1.14,91,60),
(326,1,6.00,91,83),
(327,5,3.30,91,74),
(328,1,4.75,91,54),
(329,5,3.00,92,39),
(330,5,6.80,92,85),
(331,2,8.50,92,101),
(332,5,2.20,93,97),
(333,1,4.40,93,27),
(334,2,3.20,93,99),
(335,4,5.80,93,67),
(336,3,3.80,94,26),
(337,2,3.20,94,93),
(338,4,7.20,94,82),
(339,1,2.80,95,90),
(340,1,5.20,95,84),
(341,2,3.80,95,26),
(342,3,4.50,95,11),
(343,4,11.88,95,87),
(344,4,7.00,96,38),
(345,4,11.50,96,63),
(346,3,2.20,96,97),
(347,3,2.50,96,91),
(348,3,3.20,97,99),
(349,2,5.60,97,106),
(350,1,1.43,97,61),
(351,2,4.00,97,43),
(352,3,3.20,98,77),
(353,3,6.50,98,81),
(354,4,1.71,98,62),
(355,2,7.20,98,102),
(356,5,3.00,99,39),
(357,2,4.60,99,28),
(358,4,8.00,99,70),
(359,5,7.80,100,113),
(360,3,6.80,100,85),
(361,3,7.80,101,113),
(362,3,6.00,101,83),
(363,4,3.20,101,93),
(364,5,2.60,101,65),
(365,4,7.80,102,113),
(366,3,2.80,102,40),
(367,1,6.50,102,73),
(368,1,5.20,102,76),
(369,3,10.50,103,110),
(370,1,7.50,103,31),
(371,5,8.00,103,70),
(372,1,2.50,103,71),
(373,1,4.00,103,29),
(374,4,2.80,104,90),
(375,2,13.90,104,80),
(376,3,5.20,104,84),
(377,3,2.90,104,3),
(378,2,5.20,105,84),
(379,5,1.43,105,52),
(380,4,2.90,105,3),
(381,3,3.70,105,88),
(382,5,5.50,105,22),
(383,2,6.20,106,69),
(384,1,2.90,106,3),
(385,1,4.00,106,75),
(386,4,12.50,106,112),
(387,4,2.09,106,57),
(388,2,7.00,107,105),
(389,4,2.90,107,3),
(390,1,4.90,107,20),
(391,3,1.43,107,52),
(392,5,22.90,108,13),
(393,3,9.80,108,33),
(394,3,3.80,108,89),
(395,1,6.50,109,109),
(396,5,2.00,109,18),
(397,5,1.43,109,52),
(398,3,2.80,109,90),
(399,1,7.20,110,82),
(400,5,1.14,110,60),
(401,5,7.00,110,38),
(402,5,7.50,111,42),
(403,4,5.80,111,95),
(404,2,2.40,111,108),
(405,3,2.70,111,94),
(406,5,3.80,112,26),
(407,3,6.20,112,30),
(408,3,6.80,112,85),
(409,1,3.20,113,93),
(410,3,6.20,113,69),
(411,4,3.80,113,89),
(412,4,1.71,113,62),
(413,5,8.50,113,101),
(414,3,2.09,114,58),
(415,4,2.20,114,97),
(416,1,2.09,114,56),
(417,3,12.50,114,112),
(418,3,3.20,115,77),
(419,4,12.50,115,112),
(420,3,4.90,115,20),
(421,4,4.20,115,1),
(422,2,5.30,116,14),
(423,1,2.00,116,18),
(424,3,2.80,116,41),
(425,1,2.50,117,49),
(426,4,8.20,117,32),
(427,4,11.88,118,87),
(428,1,2.20,118,97),
(429,4,1.43,119,52),
(430,2,2.09,119,59),
(431,1,6.50,119,73),
(432,4,8.50,119,101),
(433,5,1.80,120,19),
(434,4,5.80,120,67),
(435,4,5.30,121,104),
(436,2,2.90,121,3),
(437,3,12.50,121,112),
(438,4,8.20,121,32),
(439,4,7.80,122,23),
(440,1,5.50,122,22),
(441,3,4.00,122,29),
(442,4,6.20,122,69),
(443,1,4.00,123,29),
(444,3,4.75,123,54),
(445,5,7.00,123,38),
(446,2,6.50,124,73),
(447,2,2.09,124,56),
(448,5,11.90,124,111),
(449,3,10.50,124,34),
(450,1,4.60,124,28),
(451,4,5.60,125,106),
(452,1,4.40,125,27),
(453,5,3.80,125,51),
(454,1,4.00,126,43),
(455,3,3.40,126,98),
(456,2,2.00,126,48),
(457,3,4.90,126,66),
(458,4,1.80,127,44),
(459,1,8.50,127,101),
(460,4,1.80,128,19),
(461,1,2.50,128,49),
(462,1,6.20,129,30),
(463,3,7.80,129,23),
(464,4,5.20,129,84),
(465,5,2.50,129,45),
(466,5,4.10,130,24),
(467,4,3.33,130,53),
(468,4,8.50,130,101),
(469,5,3.20,131,77),
(470,3,7.00,131,38),
(471,4,6.50,131,73),
(472,1,3.70,132,88),
(473,4,6.80,132,85),
(474,2,1.80,133,21),
(475,2,1.80,133,44),
(476,3,2.80,133,40),
(477,2,2.09,133,57),
(478,2,2.09,134,56),
(479,2,4.40,134,27),
(480,5,5.51,134,50),
(481,3,7.80,134,113),
(482,2,3.70,134,88),
(483,4,6.50,135,73),
(484,3,8.00,135,70),
(485,2,6.20,135,30),
(486,5,4.30,135,4),
(487,5,5.51,135,50),
(488,3,3.20,136,99),
(489,5,3.50,136,46),
(490,1,2.70,136,94),
(491,2,3.80,136,115),
(492,4,3.00,137,37),
(493,4,2.50,137,91),
(494,1,1.43,137,52),
(495,4,2.00,138,48),
(496,3,5.30,138,104),
(497,3,7.00,139,105),
(498,1,2.50,139,45),
(499,1,1.14,139,60),
(500,5,4.30,139,4),
(501,2,1.80,139,21),
(502,3,3.20,140,93),
(503,2,8.50,140,101),
(504,5,2.00,140,8),
(505,3,22.90,140,13),
(506,2,2.40,141,108),
(507,3,4.00,141,75),
(508,1,1.43,142,61),
(509,5,6.50,142,109),
(510,1,6.50,142,73),
(511,1,7.20,142,102),
(512,1,7.00,143,25),
(513,5,4.00,143,72),
(514,1,4.90,143,20),
(515,1,3.40,144,68),
(516,3,6.20,144,30),
(517,4,4.00,144,43),
(518,4,11.50,145,63),
(519,4,7.20,145,102),
(520,1,7.20,145,82),
(521,1,2.40,145,108),
(522,3,2.90,145,3),
(523,2,7.80,146,23),
(524,1,2.80,146,40),
(525,1,2.50,146,71),
(526,4,4.60,147,28),
(527,1,2.09,147,58),
(528,4,6.20,147,30),
(529,4,6.50,147,109),
(530,4,4.10,148,24),
(531,4,2.50,148,17),
(532,1,10.50,148,34),
(533,5,4.90,149,66),
(534,2,7.00,149,25),
(535,5,4.75,149,54),
(536,5,11.90,149,111),
(537,2,3.40,149,68),
(538,2,6.20,150,30),
(539,4,4.00,150,72),
(540,1,5.30,150,14),
(541,5,10.50,151,34),
(542,5,10.50,151,110),
(543,5,4.90,152,66),
(544,3,3.50,152,114),
(545,1,4.75,152,54),
(546,4,2.50,152,45),
(547,4,1.80,152,44),
(548,5,11.90,153,111),
(549,4,13.90,153,80),
(550,2,9.80,153,33),
(551,3,10.50,153,110),
(552,5,2.50,153,45),
(553,4,1.71,154,62),
(554,4,1.80,154,44),
(555,2,4.00,154,43),
(556,2,22.90,155,13),
(557,3,7.20,155,82),
(558,2,2.70,155,94),
(559,1,13.90,156,80),
(560,5,4.00,156,43),
(561,3,6.20,156,69),
(562,5,22.90,157,13),
(563,1,3.00,157,39),
(564,1,1.80,157,21),
(565,2,2.50,157,45),
(566,2,6.20,157,69),
(567,2,11.88,158,87),
(568,4,3.80,158,51),
(569,5,7.00,158,105),
(570,2,8.00,158,70),
(571,4,2.70,158,94),
(572,5,5.20,159,84),
(573,3,5.50,159,22),
(574,4,4.40,159,27),
(575,1,2.90,159,3),
(576,4,4.00,159,29);
/*!40000 ALTER TABLE `inventarios_detallepedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_empleado`
--

DROP TABLE IF EXISTS `inventarios_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_empleado` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `rol` varchar(20) NOT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `fecha_contratacion` date DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `inventarios_empleado_usuario_id_ad3ec134_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_empleado`
--

LOCK TABLES `inventarios_empleado` WRITE;
/*!40000 ALTER TABLE `inventarios_empleado` DISABLE KEYS */;
INSERT INTO `inventarios_empleado` VALUES
(1,'Carlos','Mendoza Ríos','991234567','carlos.mendoza@mibodega.pe','CAJERO',1450.00,'2025-03-10',2),
(2,'Lucía','Paredes Soto','982345678','lucia.paredes@mibodega.pe','ALMACEN',1500.00,'2025-01-15',3),
(3,'Jorge','Quispe Huamán','973456789','jorge.quispe@mibodega.pe','ADMIN',2100.00,'2024-11-01',1),
(4,'Rosa','Gutiérrez Vargas','994561230','rosa.gutierrez@mibodega.pe','CAJERO',1450.00,'2025-06-01',4),
(5,'Diego','Salazar Quispe','985672341','diego.salazar@mibodega.pe','CAJERO',1450.00,'2025-06-01',5);
/*!40000 ALTER TABLE `inventarios_empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_entrada`
--

DROP TABLE IF EXISTS `inventarios_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_entrada` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad` int(10) unsigned NOT NULL CHECK (`cantidad` >= 0),
  `costo_unitario` decimal(10,2) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `observaciones` longtext DEFAULT NULL,
  `producto_id` bigint(20) NOT NULL,
  `proveedor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_entrada_producto_id_f1c02f2b_fk_inventari` (`producto_id`),
  KEY `inventarios_entrada_proveedor_id_0916ab03_fk_inventari` (`proveedor_id`),
  KEY `inventarios_entrada_fecha_a041da90` (`fecha`),
  KEY `idx_entrada_fecha` (`fecha` DESC),
  CONSTRAINT `inventarios_entrada_producto_id_f1c02f2b_fk_inventari` FOREIGN KEY (`producto_id`) REFERENCES `inventarios_producto` (`id`),
  CONSTRAINT `inventarios_entrada_proveedor_id_0916ab03_fk_inventari` FOREIGN KEY (`proveedor_id`) REFERENCES `inventarios_proveedor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_entrada`
--

LOCK TABLES `inventarios_entrada` WRITE;
/*!40000 ALTER TABLE `inventarios_entrada` DISABLE KEYS */;
INSERT INTO `inventarios_entrada` VALUES
(1,20,3.20,'2026-11-28 19:39:06.090386','Lote quincenal Alicorp',1,1),
(2,15,2.10,'2026-11-28 19:39:06.095431','Reposición pastas',3,1),
(3,8,5.80,'2026-11-28 19:39:06.099427','Entrega refrigerada',6,2),
(4,12,5.20,'2026-11-28 19:39:06.103967','Caja x12 unidades',7,3),
(5,10,3.40,'2026-11-28 19:39:06.108946','Saco fraccionado',4,4),
(6,15,4.20,'2026-11-28 19:49:28.597171','Guía de remisión Costeño',22,5),
(7,24,1.50,'2026-11-28 19:49:28.601696','Caja display x24',57,7),
(8,18,2.10,'2026-11-28 19:49:28.606702','Reposición salsas',92,6),
(9,12,4.80,'2026-11-28 19:49:28.611220','Bandeja UHT x12',30,8),
(10,24,1.60,'2026-11-28 19:49:28.616228','Paquete x24 botellas',45,11),
(11,12,4.20,'2026-11-28 19:49:28.620733','Display galletas',50,14),
(12,12,3.80,'2026-11-28 19:49:28.626028','Docena cuidado oral',76,21),
(13,24,4.50,'2026-11-28 19:49:28.632239','Caja conservas x24',83,23),
(14,10,3.90,'2026-11-28 19:49:28.636379','Despacho refrigerado',104,25),
(15,8,7.80,'2026-11-28 19:49:28.641124','Pedido alimentos mascotas',110,27),
(16,65,14.50,'2026-11-28 20:46:27.169635','Abastecimiento mensual almacén',16,4),
(17,65,2.80,'2026-11-28 20:46:27.174458','Abastecimiento mensual almacén',26,22),
(18,65,18.50,'2026-11-28 20:46:27.179936','Abastecimiento mensual almacén',13,4),
(19,65,5.40,'2026-11-28 20:46:27.183565','Abastecimiento mensual almacén',25,1),
(20,65,6.10,'2026-11-28 20:46:27.187692','Abastecimiento mensual almacén',23,5),
(21,65,6.20,'2026-11-28 20:46:27.192282','Abastecimiento mensual almacén',15,1),
(22,65,3.00,'2026-11-28 20:46:27.196614','Abastecimiento mensual almacén',24,4),
(23,65,3.90,'2026-11-28 20:46:27.200665','Abastecimiento mensual almacén',20,4),
(24,65,4.10,'2026-11-28 20:46:27.205366','Abastecimiento mensual almacén',14,4),
(25,65,1.20,'2026-11-28 20:46:27.209376','Abastecimiento mensual almacén',19,1),
(26,65,1.40,'2026-11-28 20:46:27.215124','Abastecimiento mensual almacén',18,6),
(27,65,1.80,'2026-11-28 20:46:27.219353','Abastecimiento mensual almacén',17,1),
(28,65,3.40,'2026-11-28 20:46:27.221901','Abastecimiento mensual almacén',4,4),
(29,65,2.10,'2026-11-28 20:46:27.225338','Abastecimiento mensual almacén',3,1),
(30,65,4.20,'2026-11-28 20:46:27.227944','Abastecimiento mensual almacén',22,5),
(31,65,3.20,'2026-11-28 20:46:27.233517','Abastecimiento mensual almacén',1,5),
(32,65,1.10,'2026-11-28 20:46:27.239823','Abastecimiento mensual almacén',21,4),
(33,65,6.20,'2026-11-28 20:46:27.243343','Abastecimiento mensual almacén',32,8),
(34,65,8.20,'2026-11-28 20:46:27.249601','Abastecimiento mensual almacén',34,2),
(35,65,7.50,'2026-11-28 20:46:27.254105','Abastecimiento mensual almacén',33,2),
(36,65,5.60,'2026-11-28 20:46:27.258000','Abastecimiento mensual almacén',35,7),
(37,65,5.80,'2026-11-28 20:46:27.261841','Abastecimiento mensual almacén',31,2),
(38,65,3.80,'2026-11-28 20:46:27.263363','Abastecimiento mensual almacén',28,2),
(39,65,3.60,'2026-11-28 20:46:27.268159','Abastecimiento mensual almacén',27,2),
(40,65,5.80,'2026-11-28 20:46:27.274504','Abastecimiento mensual almacén',6,2),
(41,65,3.20,'2026-11-28 20:46:27.279510','Abastecimiento mensual almacén',29,7),
(42,65,4.80,'2026-11-28 20:46:27.283531','Abastecimiento mensual almacén',30,8),
(43,65,5.50,'2026-11-28 20:46:27.285548','Abastecimiento mensual almacén',42,11),
(44,65,3.80,'2026-11-28 20:46:27.289875','Abastecimiento mensual almacén',47,3),
(45,65,2.80,'2026-11-28 20:46:27.294887','Abastecimiento mensual almacén',43,3),
(46,65,2.00,'2026-11-28 20:46:27.300478','Abastecimiento mensual almacén',41,3),
(47,65,2.50,'2026-11-28 20:46:27.304474','Abastecimiento mensual almacén',46,12),
(48,65,2.00,'2026-11-28 20:46:27.310680','Abastecimiento mensual almacén',40,3),
(49,65,5.20,'2026-11-28 20:46:27.313998','Abastecimiento mensual almacén',38,3),
(50,65,1.00,'2026-11-28 20:46:27.316525','Abastecimiento mensual almacén',44,11),
(51,65,1.20,'2026-11-28 20:46:27.319278','Abastecimiento mensual almacén',8,12),
(52,65,1.30,'2026-11-28 20:46:27.321289','Abastecimiento mensual almacén',48,11),
(53,65,5.20,'2026-11-28 20:46:27.325327','Abastecimiento mensual almacén',7,3),
(54,65,1.50,'2026-11-28 20:46:27.332896','Abastecimiento mensual almacén',49,11),
(55,65,2.10,'2026-11-28 20:46:27.336422','Abastecimiento mensual almacén',39,3),
(56,65,2.10,'2026-11-28 20:46:27.342275','Abastecimiento mensual almacén',37,3),
(57,65,1.60,'2026-11-28 20:46:27.348359','Abastecimiento mensual almacén',45,11),
(58,65,3.90,'2026-11-28 20:46:27.351871','Abastecimiento mensual almacén',55,13),
(59,65,3.80,'2026-11-28 20:46:27.354291','Abastecimiento mensual almacén',9,1),
(60,65,3.60,'2026-11-28 20:46:27.357972','Abastecimiento mensual almacén',54,13),
(61,65,1.40,'2026-11-28 20:46:27.365337','Abastecimiento mensual almacén',56,13),
(62,65,2.40,'2026-11-28 20:46:27.371918','Abastecimiento mensual almacén',53,14),
(63,65,2.90,'2026-11-28 20:46:27.374440','Abastecimiento mensual almacén',51,15),
(64,65,1.50,'2026-11-28 20:46:27.381535','Abastecimiento mensual almacén',59,7),
(65,65,1.10,'2026-11-28 20:46:27.385417','Abastecimiento mensual almacén',62,13),
(66,65,1.50,'2026-11-28 20:46:27.390467','Abastecimiento mensual almacén',58,7),
(67,65,4.20,'2026-11-28 20:46:27.393708','Abastecimiento mensual almacén',50,14),
(68,65,1.00,'2026-11-28 20:46:27.396547','Abastecimiento mensual almacén',61,14),
(69,65,0.90,'2026-11-28 20:46:27.400691','Abastecimiento mensual almacén',52,7),
(70,65,0.70,'2026-11-28 20:46:27.409428','Abastecimiento mensual almacén',60,14),
(71,65,1.50,'2026-11-28 20:46:27.413396','Abastecimiento mensual almacén',57,7),
(72,65,6.00,'2026-11-28 20:46:27.415407','Abastecimiento mensual almacén',70,16),
(73,65,3.10,'2026-11-28 20:46:27.419408','Abastecimiento mensual almacén',11,18),
(74,65,8.80,'2026-11-28 20:46:27.424518','Abastecimiento mensual almacén',63,16),
(75,65,4.20,'2026-11-28 20:46:27.431754','Abastecimiento mensual almacén',67,17),
(76,65,4.50,'2026-11-28 20:46:27.437343','Abastecimiento mensual almacén',69,18),
(77,65,3.60,'2026-11-28 20:46:27.441891','Abastecimiento mensual almacén',66,1),
(78,65,5.50,'2026-11-28 20:46:27.450507','Abastecimiento mensual almacén',64,1),
(79,65,2.80,'2026-11-28 20:46:27.455007','Abastecimiento mensual almacén',72,17),
(80,65,2.40,'2026-11-28 20:46:27.458024','Abastecimiento mensual almacén',68,1),
(81,65,1.80,'2026-11-28 20:46:27.461593','Abastecimiento mensual almacén',65,17),
(82,65,1.50,'2026-11-28 20:46:27.464180','Abastecimiento mensual almacén',71,4),
(83,65,13.50,'2026-11-28 20:46:27.471986','Abastecimiento mensual almacén',78,16),
(84,65,10.20,'2026-11-28 20:46:27.474995','Abastecimiento mensual almacén',80,22),
(85,65,5.20,'2026-11-28 20:46:27.480843','Abastecimiento mensual almacén',82,20),
(86,65,4.80,'2026-11-28 20:46:27.483471','Abastecimiento mensual almacén',81,20),
(87,65,2.00,'2026-11-28 20:46:27.487891','Abastecimiento mensual almacén',77,21),
(88,65,2.90,'2026-11-28 20:46:27.494823','Abastecimiento mensual almacén',75,21),
(89,65,4.90,'2026-11-28 20:46:27.499363','Abastecimiento mensual almacén',73,20),
(90,65,2.30,'2026-11-28 20:46:27.503655','Abastecimiento mensual almacén',74,22),
(91,65,2.40,'2026-11-28 20:46:27.509247','Abastecimiento mensual almacén',79,22),
(92,65,3.80,'2026-11-28 20:46:27.514047','Abastecimiento mensual almacén',76,21),
(93,65,9.50,'2026-11-28 20:46:27.516493','Abastecimiento mensual almacén',87,1),
(94,65,5.10,'2026-11-28 20:46:27.519671','Abastecimiento mensual almacén',85,23),
(95,65,2.70,'2026-11-28 20:46:27.522413','Abastecimiento mensual almacén',89,1),
(96,65,2.20,'2026-11-28 20:46:27.525467','Abastecimiento mensual almacén',93,4),
(97,65,1.70,'2026-11-28 20:46:27.531280','Abastecimiento mensual almacén',91,4),
(98,65,3.80,'2026-11-28 20:46:27.535293','Abastecimiento mensual almacén',84,23),
(99,65,1.90,'2026-11-28 20:46:27.539829','Abastecimiento mensual almacén',90,7),
(100,65,2.60,'2026-11-28 20:46:27.544833','Abastecimiento mensual almacén',88,1),
(101,65,2.80,'2026-11-28 20:46:27.551453','Abastecimiento mensual almacén',86,1),
(102,65,2.10,'2026-11-28 20:46:27.555872','Abastecimiento mensual almacén',92,6),
(103,65,4.50,'2026-11-28 20:46:27.557916','Abastecimiento mensual almacén',83,23),
(104,65,6.50,'2026-11-28 20:46:27.560902','Abastecimiento mensual almacén',101,15),
(105,65,7.80,'2026-11-28 20:46:27.564155','Abastecimiento mensual almacén',96,7),
(106,65,5.40,'2026-11-28 20:46:27.570993','Abastecimiento mensual almacén',102,6),
(107,65,3.50,'2026-11-28 20:46:27.574997','Abastecimiento mensual almacén',103,4),
(108,65,4.30,'2026-11-28 20:46:27.579524','Abastecimiento mensual almacén',95,12),
(109,65,2.20,'2026-11-28 20:46:27.582422','Abastecimiento mensual almacén',99,4),
(110,65,2.30,'2026-11-28 20:46:27.584990','Abastecimiento mensual almacén',98,4),
(111,65,1.90,'2026-11-28 20:46:27.588533','Abastecimiento mensual almacén',94,6),
(112,65,1.50,'2026-11-28 20:46:27.592059','Abastecimiento mensual almacén',97,4),
(113,65,11.50,'2026-11-28 20:46:27.598178','Abastecimiento mensual almacén',107,26),
(114,65,5.20,'2026-11-28 20:46:27.602752','Abastecimiento mensual almacén',105,26),
(115,65,4.80,'2026-11-28 20:46:27.608153','Abastecimiento mensual almacén',109,1),
(116,65,4.10,'2026-11-28 20:46:27.611785','Abastecimiento mensual almacén',106,8),
(117,65,1.60,'2026-11-28 20:46:27.615316','Abastecimiento mensual almacén',108,1),
(118,65,3.90,'2026-11-28 20:46:27.617358','Abastecimiento mensual almacén',104,25),
(119,65,8.90,'2026-11-28 20:46:27.619930','Abastecimiento mensual almacén',111,6),
(120,65,9.20,'2026-11-28 20:46:27.622954','Abastecimiento mensual almacén',112,27),
(121,65,5.50,'2026-11-28 20:46:27.629612','Abastecimiento mensual almacén',113,4),
(122,65,2.50,'2026-11-28 20:46:27.634268','Abastecimiento mensual almacén',115,4),
(123,65,7.80,'2026-11-28 20:46:27.637855','Abastecimiento mensual almacén',110,27),
(124,65,2.20,'2026-11-28 20:46:27.644597','Abastecimiento mensual almacén',114,4);
/*!40000 ALTER TABLE `inventarios_entrada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_factura`
--

DROP TABLE IF EXISTS `inventarios_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_factura` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `total` decimal(10,2) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `salida_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_factura_salida_id_1a62ffec_fk_inventarios_salida_id` (`salida_id`),
  CONSTRAINT `inventarios_factura_salida_id_1a62ffec_fk_inventarios_salida_id` FOREIGN KEY (`salida_id`) REFERENCES `inventarios_salida` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_factura`
--

LOCK TABLES `inventarios_factura` WRITE;
/*!40000 ALTER TABLE `inventarios_factura` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventarios_factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_pedido`
--

DROP TABLE IF EXISTS `inventarios_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_pedido` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha_pedido` date NOT NULL,
  `hora_pedido` time(6) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `cliente_id` bigint(20) NOT NULL,
  `empleado_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_pedido_cliente_id_916188a7_fk_inventarios_cliente_id` (`cliente_id`),
  KEY `inventarios_pedido_empleado_id_c37e7100_fk_inventari` (`empleado_id`),
  KEY `inventarios_pedido_fecha_pedido_a88e32ac` (`fecha_pedido`),
  KEY `idx_pedido_fecha_hora` (`fecha_pedido` DESC,`hora_pedido` DESC),
  CONSTRAINT `inventarios_pedido_cliente_id_916188a7_fk_inventarios_cliente_id` FOREIGN KEY (`cliente_id`) REFERENCES `inventarios_cliente` (`id`),
  CONSTRAINT `inventarios_pedido_empleado_id_c37e7100_fk_inventari` FOREIGN KEY (`empleado_id`) REFERENCES `inventarios_empleado` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_pedido`
--

LOCK TABLES `inventarios_pedido` WRITE;
/*!40000 ALTER TABLE `inventarios_pedido` DISABLE KEYS */;
INSERT INTO `inventarios_pedido` VALUES
(1,'2026-11-28','14:39:06.000000',48.40,1,1),
(2,'2026-11-28','14:39:06.000000',43.40,2,1),
(3,'2026-11-28','14:39:06.000000',25.08,3,2),
(4,'2026-11-28','14:39:06.000000',41.66,4,3),
(5,'2026-11-28','15:15:26.000000',27.46,3,1),
(6,'2026-10-15','13:32:32.000000',92.30,4,5),
(7,'2026-10-15','17:05:07.000000',168.00,10,5),
(8,'2026-10-16','20:24:47.000000',64.40,17,4),
(9,'2026-10-16','12:01:54.000000',69.90,12,3),
(10,'2026-10-16','14:58:33.000000',79.20,9,5),
(11,'2026-10-16','19:39:27.000000',52.00,16,1),
(12,'2026-10-17','16:25:42.000000',45.80,10,4),
(13,'2026-10-17','15:51:33.000000',59.20,16,3),
(14,'2026-10-17','20:27:35.000000',61.00,2,5),
(15,'2026-10-17','14:53:46.000000',33.60,16,5),
(16,'2026-10-18','08:28:37.000000',19.30,3,4),
(17,'2026-10-18','18:48:40.000000',57.20,12,1),
(18,'2026-10-18','15:37:08.000000',168.86,17,1),
(19,'2026-10-19','20:12:24.000000',43.20,1,5),
(20,'2026-10-19','18:19:28.000000',68.90,11,5),
(21,'2026-10-19','17:21:29.000000',7.00,8,4),
(22,'2026-10-19','18:58:11.000000',49.00,2,4),
(23,'2026-10-20','18:56:01.000000',93.60,5,4),
(24,'2026-10-20','12:27:34.000000',69.72,14,5),
(25,'2026-10-20','10:20:33.000000',42.60,16,4),
(26,'2026-10-20','14:34:50.000000',78.20,6,5),
(27,'2026-10-21','19:17:35.000000',63.10,7,4),
(28,'2026-10-21','09:43:03.000000',50.60,12,5),
(29,'2026-10-21','17:53:04.000000',35.20,10,5),
(30,'2026-10-21','14:00:03.000000',74.30,4,1),
(31,'2026-10-22','18:41:45.000000',71.80,2,5),
(32,'2026-10-22','18:59:16.000000',45.50,13,1),
(33,'2026-10-22','19:49:51.000000',51.20,4,1),
(34,'2026-10-22','17:07:07.000000',47.10,2,1),
(35,'2026-10-23','14:24:24.000000',70.35,8,5),
(36,'2026-10-23','18:35:25.000000',45.60,9,5),
(37,'2026-10-23','13:08:40.000000',30.00,3,5),
(38,'2026-10-23','13:40:33.000000',23.60,11,1),
(39,'2026-10-24','18:32:55.000000',82.30,5,5),
(40,'2026-10-24','15:40:29.000000',47.70,16,5),
(41,'2026-10-24','21:53:33.000000',25.90,14,5),
(42,'2026-10-25','19:06:57.000000',59.10,1,4),
(43,'2026-10-25','09:05:09.000000',56.44,13,3),
(44,'2026-10-25','16:18:22.000000',147.40,5,5),
(45,'2026-10-25','13:51:49.000000',27.00,6,5),
(46,'2026-10-25','10:01:56.000000',12.00,4,4),
(47,'2026-10-26','16:09:38.000000',52.00,8,1),
(48,'2026-10-26','18:07:22.000000',54.70,16,5),
(49,'2026-10-27','21:29:58.000000',21.60,12,1),
(50,'2026-10-27','20:42:14.000000',45.00,6,3),
(51,'2026-10-27','20:29:14.000000',75.12,12,5),
(52,'2026-10-27','18:47:08.000000',16.00,14,1),
(53,'2026-10-28','16:40:17.000000',35.70,8,3),
(54,'2026-10-28','15:40:25.000000',72.30,13,1),
(55,'2026-10-29','13:41:21.000000',92.20,2,5),
(56,'2026-10-29','17:41:39.000000',118.90,14,5),
(57,'2026-10-29','20:13:50.000000',34.20,15,4),
(58,'2026-10-30','11:29:13.000000',22.50,6,5),
(59,'2026-10-30','16:08:06.000000',64.32,1,1),
(60,'2026-10-30','13:38:30.000000',48.70,9,4),
(61,'2026-10-30','12:53:48.000000',32.00,15,1),
(62,'2026-10-31','19:46:41.000000',76.40,17,4),
(63,'2026-10-31','13:42:21.000000',63.20,12,1),
(64,'2026-10-31','17:13:01.000000',116.20,15,1),
(65,'2026-11-01','18:25:34.000000',31.50,7,1),
(66,'2026-11-01','12:50:19.000000',57.52,6,1),
(67,'2026-11-01','18:39:31.000000',60.40,1,1),
(68,'2026-11-01','19:32:02.000000',45.63,16,1),
(69,'2026-11-02','10:32:12.000000',67.50,3,4),
(70,'2026-11-02','21:27:46.000000',96.50,14,4),
(71,'2026-11-03','11:47:12.000000',34.30,4,5),
(72,'2026-11-03','18:27:12.000000',57.00,14,1),
(73,'2026-11-04','08:30:33.000000',109.00,15,5),
(74,'2026-11-04','15:24:38.000000',97.10,2,5),
(75,'2026-11-04','21:50:33.000000',70.42,17,5),
(76,'2026-11-05','09:24:51.000000',16.90,15,4),
(77,'2026-11-05','09:25:05.000000',68.50,6,4),
(78,'2026-11-05','19:09:19.000000',53.23,16,1),
(79,'2026-11-05','17:11:28.000000',123.14,7,5),
(80,'2026-11-06','20:08:18.000000',47.40,8,5),
(81,'2026-11-06','21:33:10.000000',84.92,17,1),
(82,'2026-11-06','20:07:51.000000',59.19,4,5),
(83,'2026-11-06','09:16:10.000000',23.50,2,1),
(84,'2026-11-07','15:53:32.000000',29.00,2,5),
(85,'2026-11-07','18:04:17.000000',13.90,7,1),
(86,'2026-11-07','10:35:40.000000',58.30,17,4),
(87,'2026-11-07','16:25:29.000000',9.24,3,1),
(88,'2026-11-07','15:43:39.000000',52.10,6,1),
(89,'2026-11-08','18:10:29.000000',46.50,3,1),
(90,'2026-11-08','21:33:49.000000',112.46,8,5),
(91,'2026-11-08','08:52:24.000000',56.67,3,5),
(92,'2026-11-08','18:16:15.000000',66.00,4,3),
(93,'2026-11-08','12:47:34.000000',45.00,1,5),
(94,'2026-11-09','17:32:59.000000',46.60,16,1),
(95,'2026-11-09','12:01:28.000000',76.62,10,5),
(96,'2026-11-10','21:24:17.000000',88.10,15,5),
(97,'2026-11-10','21:10:06.000000',30.23,1,1),
(98,'2026-11-11','10:38:21.000000',50.34,13,1),
(99,'2026-11-11','10:32:19.000000',56.20,2,5),
(100,'2026-11-11','14:40:31.000000',59.40,2,4),
(101,'2026-11-12','12:53:26.000000',67.20,8,5),
(102,'2026-11-12','11:00:26.000000',51.30,17,4),
(103,'2026-11-12','11:13:11.000000',85.50,16,4),
(104,'2026-11-12','09:13:25.000000',63.30,4,4),
(105,'2026-11-13','09:56:04.000000',67.75,11,4),
(106,'2026-11-13','10:07:05.000000',77.66,12,1),
(107,'2026-11-13','09:28:31.000000',34.79,2,4),
(108,'2026-11-14','16:33:15.000000',155.30,14,1),
(109,'2026-11-14','20:51:27.000000',32.05,4,5),
(110,'2026-11-14','13:27:54.000000',47.90,10,1),
(111,'2026-11-14','12:33:29.000000',73.60,10,4),
(112,'2026-11-14','21:33:19.000000',58.00,9,3),
(113,'2026-11-15','18:07:42.000000',86.34,11,4),
(114,'2026-11-15','13:36:24.000000',54.66,12,1),
(115,'2026-11-15','14:29:02.000000',91.10,1,5),
(116,'2026-11-15','12:58:55.000000',21.00,9,1),
(117,'2026-11-15','21:39:34.000000',35.30,15,1),
(118,'2026-11-16','09:44:04.000000',49.72,4,5),
(119,'2026-11-16','10:28:53.000000',50.40,1,5),
(120,'2026-11-17','10:17:40.000000',32.20,6,4),
(121,'2026-11-17','21:30:28.000000',97.30,5,5),
(122,'2026-11-17','16:39:09.000000',73.50,7,3),
(123,'2026-11-18','21:00:23.000000',53.25,3,1),
(124,'2026-11-18','16:07:52.000000',112.78,3,4),
(125,'2026-11-19','12:37:41.000000',45.80,16,3),
(126,'2026-11-19','10:39:18.000000',32.90,2,5),
(127,'2026-11-19','15:25:56.000000',15.70,4,1),
(128,'2026-11-20','13:18:19.000000',9.70,5,5),
(129,'2026-11-20','11:41:12.000000',62.90,1,1),
(130,'2026-11-20','21:26:43.000000',67.82,11,4),
(131,'2026-11-20','19:27:03.000000',63.00,11,5),
(132,'2026-11-21','21:48:05.000000',30.90,1,4),
(133,'2026-11-21','10:55:42.000000',19.78,16,4),
(134,'2026-11-21','15:43:00.000000',71.33,4,1),
(135,'2026-11-21','12:48:27.000000',111.45,10,4),
(136,'2026-11-21','19:38:36.000000',37.40,16,1),
(137,'2026-11-22','12:11:05.000000',23.43,15,1),
(138,'2026-11-22','12:54:46.000000',23.90,10,5),
(139,'2026-11-22','19:51:04.000000',49.74,13,5),
(140,'2026-11-22','11:20:51.000000',105.30,11,5),
(141,'2026-11-22','20:30:17.000000',16.80,15,5),
(142,'2026-11-23','14:00:11.000000',47.63,13,5),
(143,'2026-11-23','08:56:01.000000',31.90,2,4),
(144,'2026-11-23','15:49:03.000000',38.00,7,5),
(145,'2026-11-24','11:02:19.000000',93.10,17,5),
(146,'2026-11-24','14:15:22.000000',20.90,3,1),
(147,'2026-11-25','08:40:13.000000',71.29,1,5),
(148,'2026-11-25','09:21:58.000000',36.90,12,1),
(149,'2026-11-25','16:45:05.000000',128.55,5,5),
(150,'2026-11-26','17:54:32.000000',33.70,3,5),
(151,'2026-11-26','16:26:07.000000',105.00,12,4),
(152,'2026-11-27','09:58:18.000000',56.95,16,5),
(153,'2026-11-27','11:52:21.000000',178.70,4,4),
(154,'2026-11-27','19:05:08.000000',22.04,9,1),
(155,'2026-11-27','16:51:10.000000',72.80,1,5),
(156,'2026-11-27','18:09:01.000000',52.50,10,1),
(157,'2026-11-28','14:03:56.000000',136.70,4,4),
(158,'2026-11-28','19:40:09.000000',100.76,11,5),
(159,'2026-11-28','14:44:02.000000',79.00,17,1);
/*!40000 ALTER TABLE `inventarios_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_producto`
--

DROP TABLE IF EXISTS `inventarios_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_producto` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  `precio_compra` decimal(10,2) NOT NULL,
  `precio_venta` decimal(10,2) NOT NULL,
  `stock` int(10) unsigned NOT NULL,
  `unidad_medida` varchar(50) NOT NULL,
  `descuento` decimal(5,2) NOT NULL,
  `categoria_id` bigint(20) NOT NULL,
  `proveedor_id` bigint(20) DEFAULT NULL,
  `codigo` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `inventarios_producto_proveedor_id_8b2c89d7_fk_inventari` (`proveedor_id`),
  KEY `inventarios_producto_nombre_256a8733` (`nombre`),
  KEY `inventarios_producto_stock_8e6fa3c9` (`stock`),
  KEY `idx_prod_stock_nombre` (`stock`,`nombre`),
  KEY `idx_prod_cat_stock` (`categoria_id`,`stock`),
  CONSTRAINT `inventarios_producto_categoria_id_f5e9bca6_fk_inventari` FOREIGN KEY (`categoria_id`) REFERENCES `inventarios_categoria` (`id`),
  CONSTRAINT `inventarios_producto_proveedor_id_8b2c89d7_fk_inventari` FOREIGN KEY (`proveedor_id`) REFERENCES `inventarios_proveedor` (`id`),
  CONSTRAINT `inventarios_producto_stock_8e6fa3c9_check` CHECK (`stock` >= 0)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_producto`
--

LOCK TABLES `inventarios_producto` WRITE;
/*!40000 ALTER TABLE `inventarios_producto` DISABLE KEYS */;
INSERT INTO `inventarios_producto` VALUES
(1,'Arroz Costeño Extra 750g','Arroz superior seleccionado bolsa 750g',3.20,4.20,92,'bolsa',0.00,1,5,'BOD-0001'),
(2,'Aceite Primor Clásico 900ml','Aceite vegetal puro botella 900ml',7.50,9.50,2,'botella',0.00,1,1,'BOD-0002'),
(3,'Fideos Don Vittorio Tallarín 500g','Pasta larga sémola seleccionada',2.10,2.90,61,'paquete',0.00,1,1,'BOD-0003'),
(4,'Azúcar Rubia Cartavio 1kg','Azúcar doméstica bolsa 1kg',3.40,4.30,71,'bolsa',0.00,1,4,'BOD-0004'),
(5,'Leche Gloria Azul 390g','Leche evaporada entera lata grande',3.50,4.20,3,'lata',0.00,2,2,'BOD-0005'),
(6,'Yogurt Gloria Fresa 1L','Yogurt bebible sabor fresa botella 1L',5.80,7.50,64,'botella',5.00,2,2,'BOD-0006'),
(7,'Inca Kola Sin Azúcar 1.5L','Bebida gasificada botella familiar',5.20,7.00,90,'botella',0.00,3,3,'BOD-0007'),
(8,'Agua San Mateo Sin Gas 600ml','Agua mineral de manantial',1.20,2.00,74,'botella',0.00,3,12,'BOD-0008'),
(9,'Galleta Casino Menta x6','Sixpack galletas rellenas sabor menta',3.80,5.20,77,'paquete',0.00,4,1,'BOD-0009'),
(10,'Detergente Bolívar Floral 800g','Detergente en polvo aroma floral',7.90,10.50,2,'bolsa',0.00,5,1,'BOD-0010'),
(11,'Lejía Clorox Tradicional 1L','Desinfectante y blanqueador',3.10,4.50,70,'botella',0.00,5,18,'BOD-0011'),
(12,'Papel Higiénico Elite Doble Hoja x4','Paquete de 4 rollos doble hoja',4.60,6.20,3,'paquete',10.00,6,19,'BOD-0012'),
(13,'Arroz Paisana Superior 5kg','Bolsa familiar de arroz superior 5kg',18.50,22.90,47,'bolsa',0.00,1,4,'BOD-0013'),
(14,'Arroz Faraón Añejo 1kg','Arroz extra graneadito bolsa 1kg',4.10,5.30,79,'bolsa',0.00,1,4,'BOD-0014'),
(15,'Aceite Cocinero Vegetal 900ml','Aceite vegetal económico botella 900ml',6.20,7.90,74,'botella',0.00,1,1,'BOD-0015'),
(16,'Aceite de Oliva Carbonell 250ml','Aceite de oliva extra virgen botella vidrio',14.50,18.90,70,'botella',5.00,1,4,'BOD-0016'),
(17,'Fideos Nicolini Spaghetti 500g','Spaghetti tradicional enriquecido',1.80,2.50,65,'paquete',0.00,1,1,'BOD-0017'),
(18,'Fideos Molitalia Tornillo 250g','Fideo corto tipo tornillo para ensaladas',1.40,2.00,70,'paquete',0.00,1,6,'BOD-0018'),
(19,'Fideos Munición Alianza 250g','Fideo fino para sopas',1.20,1.80,69,'paquete',0.00,1,1,'BOD-0019'),
(20,'Azúcar Blanca Paramonga 1kg','Azúcar refinada especial para repostería',3.90,4.90,68,'bolsa',0.00,1,4,'BOD-0020'),
(21,'Sal de Mesa Emsal Yodada 1kg','Sal fina de cocina bolsa 1kg',1.10,1.80,76,'bolsa',0.00,1,4,'BOD-0021'),
(22,'Lenteja Costeño 500g','Menestra seleccionada bolsa 500g',4.20,5.50,78,'bolsa',0.00,1,5,'BOD-0022'),
(23,'Frejol Canario Costeño 500g','Frejol canario seleccionado 500g',6.10,7.80,63,'bolsa',0.00,1,5,'BOD-0023'),
(24,'Alverja Partida Valle Norte 500g','Alverja verde partida seleccionada',3.00,4.10,56,'bolsa',0.00,1,4,'BOD-0024'),
(25,'Harina Blanca Flor Preparada 1kg','Harina de trigo con polvo de hornear',5.40,7.00,58,'bolsa',0.00,1,1,'BOD-0025'),
(26,'Maicena Duryea 200g','Fécula de maíz caja 200g',2.80,3.80,62,'caja',0.00,1,22,'BOD-0026'),
(27,'Leche Gloria Light 390g','Leche evaporada parcialmente descremada',3.60,4.40,64,'lata',0.00,2,2,'BOD-0027'),
(28,'Leche Gloria Niños 390g','Leche fortificada con hierro y vitaminas',3.80,4.60,62,'lata',0.00,2,2,'BOD-0028'),
(29,'Leche Ideal Cremosita 390g','Mezcla láctea evaporada Nestlé',3.20,4.00,71,'lata',0.00,2,7,'BOD-0029'),
(30,'Leche Laive Sin Lactosa Caja 1L','Leche UHT deslactosada tetrapack 1L',4.80,6.20,63,'caja',0.00,2,8,'BOD-0030'),
(31,'Yogurt Gloria Vainilla Francesa 1L','Yogurt bebible sabor vainilla botella 1L',5.80,7.50,61,'botella',0.00,2,2,'BOD-0031'),
(32,'Yogurt Laive Griego Natural 400g','Yogurt griego cremoso pote 400g',6.20,8.20,55,'pote',0.00,2,8,'BOD-0032'),
(33,'Mantequilla Gloria con Sal Barra 200g','Mantequilla pura de vaca en barra',7.50,9.80,68,'barra',0.00,2,2,'BOD-0033'),
(34,'Queso Edam Bonlé Tajadas 180g','Queso edam laminado empaque sellado',8.20,10.50,51,'paquete',0.00,2,2,'BOD-0034'),
(35,'Leche Condensada Nestlé 393g','Leche condensada azucarada lata',5.60,7.20,69,'lata',0.00,2,7,'BOD-0035'),
(36,'Huevos Pardos La Calera Bandeja x15','Bandeja de 15 huevos pardos seleccionados',8.90,11.50,4,'bandeja',0.00,2,9,'BOD-0036'),
(37,'Inca Kola Original 500ml','Gaseosa personal sabor nacional',2.10,3.00,86,'botella',0.00,3,3,'BOD-0037'),
(38,'Coca-Cola Original 1.5L','Bebida gasificada clásica 1.5L',5.20,7.00,54,'botella',0.00,3,3,'BOD-0038'),
(39,'Coca-Cola Sin Azúcar 500ml','Gaseosa personal cero calorías',2.10,3.00,73,'botella',0.00,3,3,'BOD-0039'),
(40,'Sprite Lima Limón 500ml','Gaseosa sabor lima limón personal',2.00,2.80,65,'botella',0.00,3,3,'BOD-0040'),
(41,'Fanta Naranja 500ml','Gaseosa sabor naranja personal',2.00,2.80,72,'botella',0.00,3,3,'BOD-0041'),
(42,'Kola Real Negra 3L','Gaseosa económica tamaño familiar 3L',5.50,7.50,67,'botella',0.00,3,11,'BOD-0042'),
(43,'Agua San Luis Sin Gas 2.5L','Agua de mesa bidón práctico 2.5L',2.80,4.00,64,'botella',0.00,3,3,'BOD-0043'),
(44,'Agua Cielo Con Gas 625ml','Agua de mesa gasificada personal',1.00,1.80,59,'botella',0.00,3,11,'BOD-0044'),
(45,'Sporade Tropical 500ml','Bebida rehidratante sabor frutas tropicales',1.60,2.50,93,'botella',0.00,3,11,'BOD-0045'),
(46,'Gatorade Mandarina 500ml','Bebida isotónica deportiva',2.50,3.50,70,'botella',0.00,3,12,'BOD-0046'),
(47,'Frugos del Valle Durazno 1L','Néctar de durazno en caja 1L',3.80,5.20,66,'caja',0.00,3,3,'BOD-0047'),
(48,'Pulp Néctar Mango Caja 300ml','Jugo de mango personal tetrapack',1.30,2.00,79,'caja',0.00,3,11,'BOD-0048'),
(49,'Volt Energizante Ginseng 300ml','Bebida energizante botella 300ml',1.50,2.50,78,'botella',0.00,3,11,'BOD-0049'),
(50,'Galleta Oreo Original Paquete x6','Sixpack galletas de chocolate con crema',4.20,5.80,80,'paquete',0.00,4,14,'BOD-0050'),
(51,'Galleta Soda San Jorge Paquete x6','Galletas soda crocantes paquete familiar',2.90,4.00,75,'paquete',0.00,4,15,'BOD-0051'),
(52,'Galleta Morochas Clásica 30g','Galleta de vainilla bañada en chocolate',0.90,1.50,67,'paquete',0.00,4,7,'BOD-0052'),
(53,'Galleta Rellenitas Coco x6','Sixpack galletas dulces sabor coco',2.40,3.50,70,'paquete',0.00,4,14,'BOD-0053'),
(54,'Papas Lay\'s Clásicas 85g','Papas fritas crocantes bolsa mediana',3.60,5.00,61,'bolsa',0.00,4,13,'BOD-0054'),
(55,'Piqueo Snax Original 95g','Mix de papas, chizitos y tortillas',3.90,5.50,70,'bolsa',0.00,4,13,'BOD-0055'),
(56,'Chifles Karinto Salados 42g','Plátano verde frito en hojuelas',1.40,2.20,69,'bolsa',0.00,4,13,'BOD-0056'),
(57,'Chocolate Sublime Clásico 30g','Chocolate de leche con maní peruano',1.50,2.20,123,'barra',0.00,4,7,'BOD-0057'),
(58,'Chocolate Princesa Maní 30g','Bombón relleno con crema de maní',1.50,2.20,85,'barra',0.00,4,7,'BOD-0058'),
(59,'Chocolate Triángulo D\'Onofrio 30g','Chocolate con leche clásico',1.50,2.20,78,'barra',0.00,4,7,'BOD-0059'),
(60,'Cua Cua Wafer Bañado 18g','Wafer relleno bañado en sabor chocolate',0.70,1.20,96,'unidad',0.00,4,14,'BOD-0060'),
(61,'Doña Pepa Field 30g','Galleta bañada con grageas multicolores',1.00,1.50,81,'unidad',0.00,4,14,'BOD-0061'),
(62,'Maní Salado Karinto 50g','Maní tostado y salado en sobrecito',1.10,1.80,65,'bolsa',0.00,4,13,'BOD-0062'),
(63,'Detergente Ariel Revitalizante 780g','Detergente polvo remoción profunda',8.80,11.50,64,'bolsa',0.00,5,16,'BOD-0063'),
(64,'Detergente Marsella Aromaterapia 750g','Detergente floral económico',5.50,7.50,69,'bolsa',0.00,5,1,'BOD-0064'),
(65,'Lejía Sapolio Ropa Blanca 500ml','Blanqueador desinfectante botella chica',1.80,2.60,79,'botella',0.00,5,17,'BOD-0065'),
(66,'Lavavajillas Ayudín Limón Pasta 400g','Crema lavavajillas arrancagrasa limón',3.60,4.90,66,'pote',0.00,5,1,'BOD-0066'),
(67,'Lavavajillas Líquido Sapolio Manzana 500ml','Lavavajillas líquido concentrado',4.20,5.80,62,'botella',0.00,5,17,'BOD-0067'),
(68,'Jabón Bolívar Azul en Barra 210g','Jabón de lavar ropa clásico',2.40,3.40,64,'barra',0.00,5,1,'BOD-0068'),
(69,'Limpiatodo Poett Bebé 900ml','Limpiador perfumado para pisos',4.50,6.20,55,'botella',0.00,5,18,'BOD-0069'),
(70,'Suavizante Downy Floral 500ml','Suavizante concentrado de telas',6.00,8.00,53,'botella',0.00,5,16,'BOD-0070'),
(71,'Esponja Scotch-Brite Doble Uso','Fibra esponja verde y amarilla',1.50,2.50,75,'unidad',0.00,5,4,'BOD-0071'),
(72,'Bolsas de Basura Negrita 50L x10','Paquete de 10 bolsas resistentes',2.80,4.00,57,'paquete',0.00,5,17,'BOD-0072'),
(73,'Papel Higiénico Suave Rindemax x4','Paquete 4 rollos extra metraje',4.90,6.50,44,'paquete',0.00,6,20,'BOD-0073'),
(74,'Jabón Tocador Camay Clásico 115g','Jabón perfumado humectante',2.30,3.30,75,'barra',0.00,6,22,'BOD-0074'),
(75,'Jabón Antibacterial Protex Avena 110g','Elimina el 99.9% de bacterias',2.90,4.00,61,'barra',0.00,6,21,'BOD-0075'),
(76,'Pasta Dental Colgate Triple Acción 75ml','Crema dental anticaries menta',3.80,5.20,83,'tubo',0.00,6,21,'BOD-0076'),
(77,'Cepillo Dental Kolynos Medio','Cepillo con limpiador de lengua',2.00,3.20,61,'unidad',0.00,6,21,'BOD-0077'),
(78,'Shampoo Head & Shoulders Limpieza 375ml','Shampoo control caspa uso diario',13.50,17.50,70,'frasco',0.00,6,16,'BOD-0078'),
(79,'Shampoo Sedal Ceramidas Sachet 10ml x6','Tira de 6 sachets individuales',2.40,3.60,68,'tira',0.00,6,22,'BOD-0079'),
(80,'Desodorante Rexona Men Aerosol 150ml','Antitranspirante 48h protección',10.20,13.90,59,'unidad',0.00,6,22,'BOD-0080'),
(81,'Toallas Higiénicas Nosotras Invisible x10','Paquete de 10 toallas con alas',4.80,6.50,74,'paquete',0.00,6,20,'BOD-0081'),
(82,'Pañitos Húmedos Huggies x48','Toallitas húmedas hipoalergénicas',5.20,7.20,61,'paquete',0.00,6,20,'BOD-0082'),
(83,'Filete de Atún Florida en Aceite 140g','Conserva de atún en aceite vegetal',4.50,6.00,97,'lata',0.00,7,23,'BOD-0083'),
(84,'Trozos de Atún Campomar 160g','Trozos de atún en agua y sal',3.80,5.20,43,'lata',0.00,7,23,'BOD-0084'),
(85,'Grated de Jurel A1 en Salsa de Tomate 425g','Conserva oval familiar en salsa',5.10,6.80,56,'lata',0.00,7,23,'BOD-0085'),
(86,'Mayonesa Alacena Doypack 95g','La rica mayonesa toque de limón',2.80,3.90,78,'sobre',0.00,7,1,'BOD-0086'),
(87,'Mayonesa Alacena Grande 475g','Doypack familiar con tapa rosca',9.50,12.50,39,'sobre',5.00,7,1,'BOD-0087'),
(88,'Crema de Ají Tarí Alacena 85g','Crema de ají amarillo peruano',2.60,3.70,59,'sobre',0.00,7,1,'BOD-0088'),
(89,'Crema Huancaína Alacena 85g','Salsa huancaína lista para servir',2.70,3.80,69,'sobre',0.00,7,1,'BOD-0089'),
(90,'Kétchup Libby\'s Doypack 100g','Salsa de tomate dulce en sobre',1.90,2.80,73,'sobre',0.00,7,7,'BOD-0090'),
(91,'Mostaza B&D Doypack 100g','Mostaza suave tradicional',1.70,2.50,65,'sobre',0.00,7,4,'BOD-0091'),
(92,'Salsa Roja Pomarola Molitalia 160g','Salsa de tomate lista para pastas',2.10,3.00,100,'sobre',0.00,7,6,'BOD-0092'),
(93,'Sillao Kikko Frasco 165ml','Salsa de soya estilo oriental',2.20,3.20,66,'frasco',0.00,7,4,'BOD-0093'),
(94,'Avena 3 Ositos Clásica 170g','Hojuelas de avena precocida',1.90,2.70,63,'bolsa',0.00,8,6,'BOD-0094'),
(95,'Avena Quaker Tradicional 360g','Avena integral en hojuelas',4.30,5.80,68,'bolsa',0.00,8,12,'BOD-0095'),
(96,'Café Nescafé Tradición Frasco 50g','Café instantáneo granulado',7.80,10.20,56,'frasco',0.00,8,7,'BOD-0096'),
(97,'Café Altomayo Gourmet Sobre 8g','Café soluble peruano rinde 5 tazas',1.50,2.20,73,'sobre',0.00,8,4,'BOD-0097'),
(98,'Té Canela y Clavo McColin\'s Caja x25','Caja de 25 filtrantes aromáticos',2.30,3.40,75,'caja',0.00,8,4,'BOD-0098'),
(99,'Manzanilla Herbi Caja x25','Infusión natural digestiva x25 sobres',2.20,3.20,67,'caja',0.00,8,4,'BOD-0099'),
(100,'Pan de Molde Blanco Bimbo Mediano 480g','Pan blanco sin bordes suave',6.20,8.20,4,'bolsa',0.00,8,24,'BOD-0100'),
(101,'Pan de Molde Integral Pyc 500g','Pan rico en fibra con salvado',6.50,8.50,46,'bolsa',0.00,8,15,'BOD-0101'),
(102,'Mermelada Fanny Fresa Vaso 310g','Mermelada de fresa en vaso reutilizable',5.40,7.20,55,'frasco',0.00,8,6,'BOD-0102'),
(103,'Cereal Ángel Flakes Azucarado 180g','Hojuelas de maíz azucaradas',3.50,4.80,73,'bolsa',0.00,8,4,'BOD-0103'),
(104,'Hot Dog de Pollo San Fernando x220g','Paquete de 5 salchichas de pollo',3.90,5.30,73,'paquete',0.00,9,25,'BOD-0104'),
(105,'Jamón Pizzero Braedt 200g','Jamón cocido laminado para sándwich',5.20,7.00,55,'paquete',0.00,9,26,'BOD-0105'),
(106,'Jamonada de Pollo Suiza 200g','Embutido laminado económico',4.10,5.60,66,'paquete',0.00,9,8,'BOD-0106'),
(107,'Chorizo Parrillero Otto Kunz x400g','Chorizo precocido empaque al vacío',11.50,14.90,70,'paquete',0.00,9,26,'BOD-0107'),
(108,'Margarina Sello de Oro Barra 90g','Margarina vegetal con sal',1.60,2.40,74,'barra',0.00,9,1,'BOD-0108'),
(109,'Margarina Manty Pote 300g','Untable suave para el desayuno',4.80,6.50,50,'pote',0.00,9,1,'BOD-0109'),
(110,'Ricocan Adultos Cordero y Cereales 1kg','Alimento balanceado para perros adultos',7.80,10.50,66,'bolsa',0.00,10,27,'BOD-0110'),
(111,'Mimaskot Cachorros Pollo y Leche 900g','Alimento premium para cachorros',8.90,11.90,47,'bolsa',0.00,10,6,'BOD-0111'),
(112,'Ricocat Adultos Pescado y Pollo 1kg','Alimento completo para gatos',9.20,12.50,48,'bolsa',0.00,10,27,'BOD-0112'),
(113,'Pilas Alcalinas Duracell AA Par x2','Blíster de 2 pilas AA larga duración',5.50,7.80,61,'blister',0.00,10,4,'BOD-0113'),
(114,'Encendedor Bic Maxi Unidad','Encendedor de bolsillo seguro',2.20,3.50,79,'unidad',0.00,10,4,'BOD-0114'),
(115,'Velas Misioneras Blancas Paquete x4','Velas de parafina para emergencia',2.50,3.80,61,'paquete',0.00,10,4,'BOD-0115');
/*!40000 ALTER TABLE `inventarios_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_promocion`
--

DROP TABLE IF EXISTS `inventarios_promocion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_promocion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `descuento` decimal(5,2) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `categoria_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_promocio_categoria_id_4adf2725_fk_inventari` (`categoria_id`),
  CONSTRAINT `inventarios_promocio_categoria_id_4adf2725_fk_inventari` FOREIGN KEY (`categoria_id`) REFERENCES `inventarios_categoria` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_promocion`
--

LOCK TABLES `inventarios_promocion` WRITE;
/*!40000 ALTER TABLE `inventarios_promocion` DISABLE KEYS */;
INSERT INTO `inventarios_promocion` VALUES
(1,5.00,'2026-11-01','2026-12-31',4);
/*!40000 ALTER TABLE `inventarios_promocion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_proveedor`
--

DROP TABLE IF EXISTS `inventarios_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_proveedor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `direccion` longtext NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventarios_proveedor_nombre_c4632241` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_proveedor`
--

LOCK TABLES `inventarios_proveedor` WRITE;
/*!40000 ALTER TABLE `inventarios_proveedor` DISABLE KEYS */;
INSERT INTO `inventarios_proveedor` VALUES
(1,'Alicorp S.A.A.','Av. Argentina 4793, Callao','013150800','ventas@alicorp.com.pe'),
(2,'Leche Gloria S.A.','Av. República de Panamá 2461, La Victoria','014707170','contacto@gloria.com.pe'),
(3,'Arca Continental Lindley','Av. Javier Prado Este 6210, La Molina','013113000','pedidos@lindley.pe'),
(4,'Distribuidora Mayorista Santa Anita','Mercado Productores Puesto B-14, Ate','987654321','mayorista.sa@gmail.com'),
(5,'Costeño Alimentos S.A.C.','Av. El Derby 254, Santiago de Surco','016169300','ventas@costenoalimentos.com.pe'),
(6,'Molitalia S.A.','Av. Venezuela 2850, Cercado de Lima','015136262','atencion@molitalia.com.pe'),
(7,'Nestlé Perú S.A.','Calle Luis Galvani 493, Ate','080010210','pedidos@pe.nestle.com'),
(8,'Laive S.A.','Av. Nicolás de Piérola 601, Ate','016187600','servicioalcliente@laive.pe'),
(9,'Granja Avícola La Calera S.A.C.','Calle Las Camelias 790, San Isidro','017156000','comercial@lacalera.pe'),
(10,'Industrias San Miguel - ISM','Av. La Paz 1450, Huachipa','016144800','ventas@grupoism.pe'),
(11,'AJEPER S.A.','Av. La Paz Mz. D Lote 15, Huachipa','013134500','distribucion@ajegroup.com'),
(12,'CBC Perú - PepsiCo Bebidas','Av. Paseo de la República 3245, San Isidro','016125500','pedidos@cbc.co'),
(13,'PepsiCo Alimentos Perú S.R.L.','Av. Francisco Bolognesi 550, Santa Anita','013174000','snacks@pepsico.com'),
(14,'Mondelez Perú S.A.','Av. Venezuela 2470, Cercado de Lima','080000166','ventas@mdlz.com'),
(15,'Panificadora San Jorge S.A.','Av. Carlos Villarán 1050, La Victoria','012248619','comercial@sanjorge.com.pe'),
(16,'Procter & Gamble Perú S.R.L.','Av. Rivera Navarrete 475, San Isidro','080054007','distribuidores@pg.com'),
(17,'Intradevco Industrial S.A. (Sapolio)','Av. Producción Nacional 188, Chorrillos','014674999','ventas@intradevco.com'),
(18,'Clorox Perú S.A.','Av. Las Vegas 393, San Juan de Miraflores','016140800','contacto.peru@clorox.com'),
(19,'Softys Perú S.A.C. (Elite)','Carretera Panamericana Norte Km 24.5, Puente Piedra','016197400','comercial.pe@softys.com'),
(20,'Kimberly-Clark Perú S.R.L.','Av. Paseo de la República 5895, Miraflores','080000109','atencion.pe@kcc.com'),
(21,'Colgate-Palmolive Perú S.A.','Av. Las Camelias 511, San Isidro','080013636','pedidos_pe@colpal.com'),
(22,'Unilever Andina Perú S.A.','Av. Paseo de la República 5895, Miraflores','080051990','ventas.peru@unilever.com'),
(23,'Pesquera Hayduk S.A. (Campomar)','Av. Manuel Olguín 501, Surco','012112999','campomar@hayduk.com.pe'),
(24,'Bimbo del Perú S.A.','Jr. Jorge Chávez 860, Carmen de la Legua, Callao','016130600','clientes.pe@grupobimbo.com'),
(25,'San Fernando S.A.','Av. República de Panamá 4295, Surquillo','012135300','pedidos@san-fernando.com.pe'),
(26,'Sigma Alimentos Perú (Braedt / Otto Kunz)','Av. Comunidad Industrial 315, Chorrillos','016187500','ventas@sigma-alimentos.com'),
(27,'Rinti S.A. (Ricocan / Ricocat)','Av. Industrial 491, Ate','012038900','comercial@rinti.com.pe');
/*!40000 ALTER TABLE `inventarios_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventarios_salida`
--

DROP TABLE IF EXISTS `inventarios_salida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios_salida` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` datetime(6) NOT NULL,
  `destino` varchar(100) DEFAULT NULL,
  `observaciones` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventarios_salida`
--

LOCK TABLES `inventarios_salida` WRITE;
/*!40000 ALTER TABLE `inventarios_salida` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventarios_salida` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-28 15:46:38
