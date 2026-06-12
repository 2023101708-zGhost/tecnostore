/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: 18.217.29.56    Database: bdTiendaComputadoras
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-0+deb13u1 from Debian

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
-- Table structure for table `carrito`
--

DROP TABLE IF EXISTS `carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito` (
  `idCarrito` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  `fechaCreacion` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`idCarrito`),
  KEY `fk_carrito_usuario` (`idUsuario`),
  CONSTRAINT `fk_carrito_usuario` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito`
--

LOCK TABLES `carrito` WRITE;
/*!40000 ALTER TABLE `carrito` DISABLE KEYS */;
INSERT INTO `carrito` VALUES
(1,7,'2026-06-12 05:20:28'),
(2,4,'2026-06-12 05:21:16');
/*!40000 ALTER TABLE `carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `idCategoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombreCategoria` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idCategoria`),
  UNIQUE KEY `nombreCategoria` (`nombreCategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES
(1,'Laptops','Laptops gamers','laptops.jpg'),
(2,'Tarjetas Graficas','GPU NVIDIA y AMD','gpu.jpg'),
(3,'Procesadores','Procesadores Intel y Ryzen','procesador.jpg'),
(4,'Monitores','Monitores gamers','monitor.jpg'),
(5,'Accesorios','Mouse, teclados y audifonos','accesorios.jpg');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comentarios`
--

DROP TABLE IF EXISTS `comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comentarios` (
  `idComentario` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `comentario` text NOT NULL,
  `calificacion` int(11) NOT NULL,
  `fechaComentario` datetime DEFAULT current_timestamp(),
  `respuestaAdmin` text DEFAULT NULL,
  `fechaRespuesta` datetime DEFAULT NULL,
  PRIMARY KEY (`idComentario`),
  KEY `fk_comentario_usuario` (`idUsuario`),
  KEY `fk_comentario_producto` (`idProducto`),
  CONSTRAINT `fk_comentario_producto` FOREIGN KEY (`idProducto`) REFERENCES `productos` (`idProducto`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comentario_usuario` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_calificacion` CHECK (`calificacion` >= 1 and `calificacion` <= 5)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comentarios`
--

LOCK TABLES `comentarios` WRITE;
/*!40000 ALTER TABLE `comentarios` DISABLE KEYS */;
INSERT INTO `comentarios` VALUES
(1,4,2,'        Buen producto!',5,'2026-06-10 22:53:25',NULL,NULL),
(2,4,1,' Excelente producto!',1,'2026-06-10 23:12:10',NULL,NULL),
(3,4,1,'          asd',1,'2026-06-10 23:12:27','!Seguiremos mejorando!','2026-06-11 22:30:30'),
(4,4,1,'        wdwad',5,'2026-06-10 23:17:04','gracias por tu comentario','2026-06-11 22:30:15'),
(5,4,1,'        vas para arriba 🔥',5,'2026-06-11 22:45:23',NULL,NULL),
(6,4,1,'        vas para arriba 🔥',5,'2026-06-11 22:45:27',NULL,NULL),
(7,4,1,'        vas para arriba ',5,'2026-06-11 22:45:32',NULL,NULL),
(8,4,1,'        Vas para abajo 🔥',1,'2026-06-11 22:46:11',NULL,NULL),
(9,4,1,'        Separame uno  bro\r\n\r\n\r\n\r\n       Pero de mi vista 🔥',4,'2026-06-11 22:48:02',NULL,NULL),
(10,4,1,'        Separame uno  bro\r\n\r\n\r\n\r\n       Pero de mi vista 🔥',4,'2026-06-11 22:48:05','xd','2026-06-11 22:48:46'),
(11,4,1,'      Bendito sea el ciego que ve esos precios 🗣',2,'2026-06-11 22:55:55',NULL,NULL),
(12,4,1,'      Bendito sea el ciego que ve esos precios 🗣',2,'2026-06-11 22:55:59',NULL,NULL),
(13,4,1,'        SAdada',5,'2026-06-11 23:04:14',NULL,NULL),
(14,4,1,'        awdwadawd',3,'2026-06-11 23:06:05',NULL,NULL),
(15,4,1,'        awdwadawdadwa',4,'2026-06-11 23:07:21',NULL,NULL),
(16,4,1,'        awdwadawdadwa51515',4,'2026-06-11 23:14:34',NULL,NULL),
(17,4,1,'        awdawdawdawdaw',4,'2026-06-11 23:17:39',NULL,NULL),
(18,4,1,'        awdawdawdawdaw',4,'2026-06-11 23:18:34',NULL,NULL),
(19,4,1,'        dwadawdfvfv',4,'2026-06-11 23:18:48',NULL,NULL),
(20,4,1,'        wfawfawf',4,'2026-06-11 23:22:36',NULL,NULL),
(21,4,1,'        awdawdaw',3,'2026-06-11 23:24:19',NULL,NULL),
(22,4,1,'        Buen producto, Buena presentacion (eso es todo lo que le falta)',1,'2026-06-12 02:15:41',NULL,NULL);
/*!40000 ALTER TABLE `comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_carrito`
--

DROP TABLE IF EXISTS `detalle_carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_carrito` (
  `idDetalleCarrito` int(11) NOT NULL AUTO_INCREMENT,
  `idCarrito` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idDetalleCarrito`),
  KEY `fk_detalle_carrito` (`idCarrito`),
  KEY `fk_detalle_producto` (`idProducto`),
  CONSTRAINT `fk_detalle_carrito` FOREIGN KEY (`idCarrito`) REFERENCES `carrito` (`idCarrito`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`idProducto`) REFERENCES `productos` (`idProducto`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_carrito`
--

LOCK TABLES `detalle_carrito` WRITE;
/*!40000 ALTER TABLE `detalle_carrito` DISABLE KEYS */;
INSERT INTO `detalle_carrito` VALUES
(1,1,6,1,6200.00,6200.00),
(2,1,7,1,3900.00,3900.00),
(3,2,40,1,5800.00,5800.00);
/*!40000 ALTER TABLE `detalle_carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `idDetallePedido` int(11) NOT NULL AUTO_INCREMENT,
  `idPedido` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idDetallePedido`),
  KEY `fk_detallepedido_pedido` (`idPedido`),
  KEY `fk_detallepedido_producto` (`idProducto`),
  CONSTRAINT `fk_detallepedido_pedido` FOREIGN KEY (`idPedido`) REFERENCES `pedidos` (`idPedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_detallepedido_producto` FOREIGN KEY (`idProducto`) REFERENCES `productos` (`idProducto`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES
(1,1,1,1,4599.90,4599.90),
(2,3,2,1,2200.00,2200.00),
(3,4,1,1,4599.90,4599.90),
(4,5,7,2,3900.00,7800.00),
(5,6,10,1,2600.00,2600.00),
(6,7,7,1,3900.00,3900.00),
(7,8,7,1,3900.00,3900.00),
(8,9,7,1,3900.00,3900.00),
(9,10,7,1,3900.00,3900.00),
(10,11,7,1,3900.00,3900.00),
(11,12,7,1,3900.00,3900.00),
(12,13,11,1,3200.00,3200.00),
(13,14,1,1,4599.90,4599.90),
(14,15,15,1,450.00,450.00),
(15,16,2,1,2200.00,2200.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `envios`
--

DROP TABLE IF EXISTS `envios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `envios` (
  `idEnvio` int(11) NOT NULL AUTO_INCREMENT,
  `idPedido` int(11) NOT NULL,
  `empresaEnvio` varchar(100) DEFAULT NULL,
  `costoEnvio` decimal(10,2) DEFAULT NULL,
  `numeroTracking` varchar(100) DEFAULT NULL,
  `estadoEnvio` varchar(50) DEFAULT NULL,
  `fechaEnvio` datetime DEFAULT NULL,
  `fechaEntrega` datetime DEFAULT NULL,
  PRIMARY KEY (`idEnvio`),
  KEY `fk_envio_pedido` (`idPedido`),
  CONSTRAINT `fk_envio_pedido` FOREIGN KEY (`idPedido`) REFERENCES `pedidos` (`idPedido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `envios`
--

LOCK TABLES `envios` WRITE;
/*!40000 ALTER TABLE `envios` DISABLE KEYS */;
/*!40000 ALTER TABLE `envios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marcas`
--

DROP TABLE IF EXISTS `marcas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `marcas` (
  `idMarca` int(11) NOT NULL AUTO_INCREMENT,
  `nombreMarca` varchar(100) NOT NULL,
  PRIMARY KEY (`idMarca`),
  UNIQUE KEY `nombreMarca` (`nombreMarca`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marcas`
--

LOCK TABLES `marcas` WRITE;
/*!40000 ALTER TABLE `marcas` DISABLE KEYS */;
INSERT INTO `marcas` VALUES
(10,'Acer'),
(4,'AMD'),
(1,'ASUS'),
(7,'Corsair'),
(12,'Gigabyte'),
(8,'HP'),
(3,'Intel'),
(9,'Lenovo'),
(11,'LG'),
(6,'Logitech'),
(2,'MSI'),
(5,'NVIDIA');
/*!40000 ALTER TABLE `marcas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificaciones`
--

DROP TABLE IF EXISTS `notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificaciones` (
  `idNotificacion` int(11) NOT NULL AUTO_INCREMENT,
  `mensaje` varchar(255) DEFAULT NULL,
  `leido` tinyint(1) DEFAULT 0,
  `fecha` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`idNotificacion`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificaciones`
--

LOCK TABLES `notificaciones` WRITE;
/*!40000 ALTER TABLE `notificaciones` DISABLE KEYS */;
INSERT INTO `notificaciones` VALUES
(1,'Sebastián realizo una compra por S/ 3,900.00',1,'2026-06-11 22:07:36'),
(2,'Sebastián realizo una compra por S/ 3,200.00',1,'2026-06-11 22:07:47'),
(3,'Sebastián realizo una compra por S/ 4,599.90',0,'2026-06-11 22:39:36'),
(4,'Sebastián comento el producto Laptop ASUS TUF F15',0,'2026-06-11 23:24:19'),
(5,'Sebastián comento el producto Laptop ASUS TUF F15',0,'2026-06-12 02:15:41');
/*!40000 ALTER TABLE `notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagos`
--

DROP TABLE IF EXISTS `pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagos` (
  `idPago` int(11) NOT NULL AUTO_INCREMENT,
  `idPedido` int(11) NOT NULL,
  `plataformaPago` varchar(50) DEFAULT NULL,
  `codigoTransaccion` varchar(100) DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `estadoPago` varchar(50) DEFAULT NULL,
  `fechaPago` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`idPago`),
  KEY `fk_pago_pedido` (`idPedido`),
  CONSTRAINT `fk_pago_pedido` FOREIGN KEY (`idPedido`) REFERENCES `pedidos` (`idPedido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos`
--

LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES
(1,1,'Yape','PAY-8336',4599.90,'Pagado','2026-05-26 03:51:26'),
(2,2,'Yape','PAY-2081',0.00,'Pagado','2026-05-26 03:52:05'),
(3,3,'Tarjeta','PAY-5330',2200.00,'Pagado','2026-05-26 03:55:38'),
(4,4,'Yape','PAY-1812',4599.90,'Pagado','2026-05-29 02:44:47'),
(5,5,'Yape','PAY-1478',7800.00,'Pagado','2026-05-29 14:41:21'),
(6,6,'Plin','PAY-8826',2600.00,'Pagado','2026-06-10 22:07:19'),
(7,7,'Tarjeta','PAY-1232',3900.00,'Pagado','2026-06-11 21:48:08'),
(8,8,'Tarjeta','PAY-9326',3900.00,'Pagado','2026-06-11 21:48:30'),
(9,9,'Tarjeta','PAY-6354',3900.00,'Pagado','2026-06-11 21:49:01'),
(10,10,'Tarjeta','PAY-6179',3900.00,'Pagado','2026-06-11 22:01:55'),
(11,11,'Tarjeta','PAY-9375',3900.00,'Pagado','2026-06-11 22:06:29'),
(12,12,'Tarjeta','PAY-9620',3900.00,'Pagado','2026-06-11 22:07:36'),
(13,13,'Tarjeta','PAY-1590',3200.00,'Pagado','2026-06-11 22:07:47'),
(14,14,'Yape','PAY-9611',4599.90,'Pagado','2026-06-11 22:39:36'),
(15,15,'Tarjeta','PAY-8992',450.00,'Pagado','2026-06-12 02:35:29'),
(16,16,'Tarjeta','PAY-1400',2200.00,'Pagado','2026-06-12 04:56:49');
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `idPedido` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  `fechaPedido` datetime DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `estadoPedido` varchar(50) DEFAULT 'Pendiente',
  `metodoPago` varchar(50) DEFAULT NULL,
  `direccionEnvio` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idPedido`),
  KEY `fk_pedido_usuario` (`idUsuario`),
  CONSTRAINT `fk_pedido_usuario` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES
(1,4,'2026-05-26 03:51:26',4599.90,'Pendiente','Yape','Asent.H.Bocanegra C-8 Lt.10'),
(2,4,'2026-05-26 03:52:05',0.00,'Pendiente','Yape','Asent.H.Bocanegra C-8 Lt.10'),
(3,4,'2026-05-26 03:55:38',2200.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(4,4,'2026-05-29 02:44:47',4599.90,'Pendiente','Yape','Asent.H.Bocanegra C-8 Lt.10'),
(5,6,'2026-05-29 14:41:21',7800.00,'Pendiente','Yape','Av. Prado'),
(6,4,'2026-06-10 22:07:19',2600.00,'Pendiente','Plin','Asent.H.Bocanegra C-8 Lt.10'),
(7,4,'2026-06-11 21:48:08',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(8,4,'2026-06-11 21:48:30',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(9,4,'2026-06-11 21:49:01',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(10,4,'2026-06-11 22:01:55',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(11,4,'2026-06-11 22:06:29',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(12,4,'2026-06-11 22:07:36',3900.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(13,4,'2026-06-11 22:07:47',3200.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(14,4,'2026-06-11 22:39:36',4599.90,'Pendiente','Yape','Asent.H.Bocanegra C-8 Lt.10'),
(15,4,'2026-06-12 02:35:29',450.00,'Pendiente','Tarjeta','Asent.H.Bocanegra C-8 Lt.10'),
(16,7,'2026-06-12 04:56:49',2200.00,'Pendiente','Tarjeta','Huandoy 578, San Miguel 15088');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `idProducto` int(11) NOT NULL AUTO_INCREMENT,
  `nombreProducto` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `imagen` varchar(255) DEFAULT NULL,
  `descuento` decimal(5,2) DEFAULT 0.00,
  `garantia` varchar(100) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1,
  `fechaRegistro` datetime DEFAULT current_timestamp(),
  `idCategoria` int(11) NOT NULL,
  `idMarca` int(11) NOT NULL,
  PRIMARY KEY (`idProducto`),
  KEY `fk_producto_categoria` (`idCategoria`),
  KEY `fk_producto_marca` (`idMarca`),
  CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`idCategoria`) REFERENCES `categorias` (`idCategoria`) ON UPDATE CASCADE,
  CONSTRAINT `fk_producto_marca` FOREIGN KEY (`idMarca`) REFERENCES `marcas` (`idMarca`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES
(1,'Laptop ASUS TUF F15','Laptop Gamer Core i7 RTX 4060',4599.90,12,'asusf15.jpg',10.00,'2 años',1,'2026-05-14 04:09:07',1,1),
(2,'RTX 4060 8GB','Tarjeta Grafica NVIDIA',2200.00,8,'rtx4060.jpg',5.00,'1 año',1,'2026-05-14 04:09:07',2,5),
(3,'Ryzen 7 7800X','Procesador AMD Ryzen',1800.00,20,'ryzen7.jpg',0.00,'1 año',1,'2026-05-14 04:09:07',3,4),
(4,'Monitor MSI 27','Monitor Gamer 165Hz',1200.00,12,'monitor.jpg',8.00,'1 año',1,'2026-05-14 04:09:07',4,2),
(5,'Mouse Logitech G502','Mouse Gamer RGB',180.00,50,'mouse.jpg',0.00,'6 meses',1,'2026-05-14 04:09:07',5,6),
(6,'Laptop Lenovo Legion 5','Laptop Gamer Ryzen 7 RTX 4070',6200.00,10,'lenovoleg5.jpg',12.00,'2 años',1,'2026-05-29 04:03:12',1,9),
(7,'Laptop HP Victus','Laptop Gamer Core i5 RTX 3050',3900.00,1,'hpvic.jpg',5.00,'1 año',1,'2026-05-29 04:03:12',1,8),
(8,'RTX 4070 Ti','Tarjeta Grafica NVIDIA 12GB',4200.00,5,'rtx4070ti.jpg',3.00,'1 año',1,'2026-05-29 04:03:12',2,5),
(9,'RTX 4080 SUPER','Tarjeta Grafica Gamer',6500.00,4,'rtx4080sup.jpg',2.00,'1 año',1,'2026-05-29 04:03:12',2,5),
(10,'Ryzen 9 7900X','Procesador AMD Ryzen 9',2600.00,8,'ryzen9.jpg',0.00,'1 año',1,'2026-05-29 04:03:12',3,4),
(11,'Intel Core i9 14900K','Procesador Intel 14va Gen',3200.00,6,'Inteli9.jpg',0.00,'1 año',1,'2026-05-29 04:03:12',3,3),
(12,'Monitor ASUS TUF 27','Monitor 240Hz Gamer',1800.00,10,'monitorasus.jpg',10.00,'1 año',1,'2026-05-29 04:03:12',4,1),
(13,'Monitor Samsung Odyssey','Monitor Curvo 32\"',2400.00,6,'monitorsamsung.jpg',5.00,'1 año',1,'2026-05-29 04:03:12',4,2),
(14,'Mouse Corsair M65','Mouse Gamer RGB',250.00,20,'mouseM65.jpg',0.00,'6 meses',1,'2026-05-29 04:03:12',5,7),
(15,'Mouse Logitech G Pro','Mouse Inalambrico Gamer',450.00,14,'mouse6Pro.jpg',5.00,'6 meses',1,'2026-05-29 04:03:12',5,6),
(40,'Laptop ASUS ROG Strix G16','Laptop Gamer Core i7 RTX 4060',5800.00,12,'asusrogstrixg16.jpg',8.00,'2 años',1,'2026-06-12 03:20:53',1,1),
(41,'Laptop Acer Nitro 5','Laptop Gamer Ryzen 7 RTX 4060',4700.00,9,'acernitro5.jpg',10.00,'1 año',1,'2026-06-12 03:20:53',1,10),
(42,'RTX 4060 Ti','Tarjeta Grafica NVIDIA 16GB',2800.00,11,'rtx4060ti.jpg',5.00,'1 año',1,'2026-06-12 03:20:53',2,5),
(43,'RX 7800 XT','Tarjeta Grafica AMD Radeon 16GB',3100.00,8,'rx7800xt.jpg',4.00,'1 año',1,'2026-06-12 03:20:53',2,4),
(44,'Ryzen 7 7800X3D','Procesador Gamer AMD',2100.00,10,'ryzen7800x3d.jpg',3.00,'1 año',1,'2026-06-12 03:20:53',3,4),
(45,'Intel Core i7 14700K','Procesador Intel 14va Gen',2400.00,12,'i714700k.jpg',2.00,'1 año',1,'2026-06-12 03:20:53',3,3),
(46,'Monitor LG UltraGear 27','Monitor Gamer 165Hz IPS',1450.00,14,'lgultragear27.jpg',8.00,'1 año',1,'2026-06-12 03:20:53',4,11),
(47,'Monitor Gigabyte G32QC','Monitor Curvo QHD 165Hz',1900.00,7,'gigabyteg32qc.jpg',6.00,'1 año',1,'2026-06-12 03:20:53',4,12),
(48,'Teclado Logitech G915','Teclado Mecánico Inalámbrico RGB',850.00,10,'g915.jpg',5.00,'1 año',1,'2026-06-12 03:20:53',5,6),
(49,'Teclado Corsair K70 RGB','Teclado Mecánico Cherry MX',650.00,13,'corsairk70.jpg',4.00,'1 año',1,'2026-06-12 03:20:53',5,7),
(50,'Mouse Razer DeathAdder V3','Mouse Gamer Ergonómico',320.00,18,'deathadderv3.jpg',3.00,'6 meses',1,'2026-06-12 03:20:53',5,12),
(51,'Mouse SteelSeries Rival 5','Mouse Gamer Multibotón',280.00,16,'rival5.jpg',2.00,'6 meses',1,'2026-06-12 03:20:53',5,11);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promociones`
--

DROP TABLE IF EXISTS `promociones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `promociones` (
  `idPromocion` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `descuento` decimal(5,2) NOT NULL,
  `fechaInicio` date DEFAULT NULL,
  `fechaFin` date DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`idPromocion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promociones`
--

LOCK TABLES `promociones` WRITE;
/*!40000 ALTER TABLE `promociones` DISABLE KEYS */;
/*!40000 ALTER TABLE `promociones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `idRol` int(11) NOT NULL AUTO_INCREMENT,
  `nombreRol` varchar(50) NOT NULL,
  PRIMARY KEY (`idRol`),
  UNIQUE KEY `nombreRol` (`nombreRol`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES
(1,'Administrador'),
(2,'Cliente'),
(3,'Vendedor');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idUsuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `tokenRecuperacion` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1,
  `fechaRegistro` datetime DEFAULT current_timestamp(),
  `idRol` int(11) NOT NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_usuario_rol` (`idRol`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`idRol`) REFERENCES `roles` (`idRol`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES
(1,'Admin','Sistema','admin@gmail.com','admin123','999999999','Lima',NULL,1,'2026-05-14 04:09:06',1),
(2,'Carlos','Ramirez','carlos@gmail.com','123456','988777666','Arequipa',NULL,1,'2026-05-14 04:09:06',2),
(3,'Luis','Vendedor','vendedor@gmail.com','123456','977888555','Lima',NULL,1,'2026-05-14 04:09:06',3),
(4,'Sebastián','Vega','gabriel@example.com','holamundo123','9987774556','Asent.H.Bocanegra C-8 Lt.10',NULL,1,'2026-05-14 22:53:00',2),
(5,'Jorge','Gonzales','jorgegonzales@gmail.com','jorgegonzales123','987165345','Av. Lince',NULL,1,'2026-05-15 13:56:09',2),
(6,'Jorge','Diaz','Jorgediaz@gmail.com','jorge','981278340','Av. Prado',NULL,1,'2026-05-29 14:39:22',2),
(7,'Juan','Gabriel Flores','juangabrielflores@gmail.com','onpesinos123','955254421','Huandoy 578, San Miguel 15088',NULL,1,'2026-06-12 04:55:26',2);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'bdTiendaComputadoras'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_cantidad_carrito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_actualizar_cantidad_carrito`(
    IN p_idDetalle INT,
    IN p_cantidad INT
)
BEGIN

    UPDATE detalle_carrito
    SET
        cantidad = p_cantidad,
        subtotal = precio * p_cantidad
    WHERE idDetalleCarrito = p_idDetalle;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_categoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_actualizar_categoria`(
    IN p_idCategoria INT,
    IN p_nombre VARCHAR(100),
    IN p_descripcion TEXT
)
BEGIN

    UPDATE categorias
    SET
        nombreCategoria = p_nombre,
        descripcion = p_descripcion
    WHERE idCategoria = p_idCategoria;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_estado_pedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_actualizar_estado_pedido`(
    IN p_idPedido INT,
    IN p_estado VARCHAR(50)
)
BEGIN

    UPDATE pedidos
    SET estadoPedido = p_estado
    WHERE idPedido = p_idPedido;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_actualizar_producto`(
    IN p_idProducto INT,
    IN p_nombre VARCHAR(150),
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(10,2),
    IN p_stock INT
)
BEGIN

    UPDATE productos
    SET
        nombreProducto = p_nombre,
        descripcion = p_descripcion,
        precio = p_precio,
        stock = p_stock
    WHERE idProducto = p_idProducto;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_agregar_carrito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_agregar_carrito`(
    IN p_idCarrito INT,
    IN p_idProducto INT,
    IN p_cantidad INT
)
BEGIN

    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_subtotal DECIMAL(10,2);

    SELECT precio
    INTO v_precio
    FROM productos
    WHERE idProducto = p_idProducto;

    SET v_subtotal = v_precio * p_cantidad;

    INSERT INTO detalle_carrito(
        idCarrito,
        idProducto,
        cantidad,
        precio,
        subtotal
    )
    VALUES(
        p_idCarrito,
        p_idProducto,
        p_cantidad,
        v_precio,
        v_subtotal
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_agregar_categoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_agregar_categoria`(
    IN p_nombre VARCHAR(100),
    IN p_descripcion TEXT,
    IN p_imagen VARCHAR(255)
)
BEGIN

    INSERT INTO categorias(
        nombreCategoria,
        descripcion,
        imagen
    )
    VALUES(
        p_nombre,
        p_descripcion,
        p_imagen
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_agregar_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_agregar_producto`(
    IN p_nombre VARCHAR(150),
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(10,2),
    IN p_stock INT,
    IN p_imagen VARCHAR(255),
    IN p_descuento DECIMAL(5,2),
    IN p_garantia VARCHAR(100),
    IN p_categoria INT,
    IN p_marca INT
)
BEGIN

    INSERT INTO productos(
        nombreProducto,
        descripcion,
        precio,
        stock,
        imagen,
        descuento,
        garantia,
        idCategoria,
        idMarca
    )
    VALUES(
        p_nombre,
        p_descripcion,
        p_precio,
        p_stock,
        p_imagen,
        p_descuento,
        p_garantia,
        p_categoria,
        p_marca
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buscar_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_buscar_producto`(
    IN p_texto VARCHAR(100)
)
BEGIN

    SELECT
        *
    FROM productos
    WHERE nombreProducto LIKE CONCAT('%', p_texto, '%')
    OR descripcion LIKE CONCAT('%', p_texto, '%');

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_comentar_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_comentar_producto`(
    IN p_idUsuario INT,
    IN p_idProducto INT,
    IN p_comentario TEXT,
    IN p_calificacion INT
)
BEGIN

    INSERT INTO comentarios(
        idUsuario,
        idProducto,
        comentario,
        calificacion
    )
    VALUES(
        p_idUsuario,
        p_idProducto,
        p_comentario,
        p_calificacion
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_crear_carrito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_crear_carrito`(
    IN p_idUsuario INT
)
BEGIN

    INSERT INTO carrito(idUsuario)
    VALUES(p_idUsuario);

    SELECT LAST_INSERT_ID() AS idCarrito;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_crear_pedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_crear_pedido`(
    IN p_idUsuario INT,
    IN p_total DECIMAL(10,2),
    IN p_metodoPago VARCHAR(50),
    IN p_direccion VARCHAR(255)
)
BEGIN

    INSERT INTO pedidos(
        idUsuario,
        total,
        estadoPedido,
        metodoPago,
        direccionEnvio
    )
    VALUES(
        p_idUsuario,
        p_total,
        'Pendiente',
        p_metodoPago,
        p_direccion
    );

    SELECT LAST_INSERT_ID() AS idPedido;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_detalle_pedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_detalle_pedido`(
    IN p_idPedido INT,
    IN p_idProducto INT,
    IN p_cantidad INT
)
BEGIN

    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_subtotal DECIMAL(10,2);

    SELECT precio
    INTO v_precio
    FROM productos
    WHERE idProducto = p_idProducto;

    SET v_subtotal = v_precio * p_cantidad;

    INSERT INTO detalle_pedido(
        idPedido,
        idProducto,
        cantidad,
        precio,
        subtotal
    )
    VALUES(
        p_idPedido,
        p_idProducto,
        p_cantidad,
        v_precio,
        v_subtotal
    );

    UPDATE productos
    SET stock = stock - p_cantidad
    WHERE idProducto = p_idProducto;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_categoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_eliminar_categoria`(
    IN p_idCategoria INT
)
BEGIN

    DELETE FROM categorias
    WHERE idCategoria = p_idCategoria;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_item_carrito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_eliminar_item_carrito`(
    IN p_idDetalle INT
)
BEGIN

    DELETE FROM detalle_carrito
    WHERE idDetalleCarrito = p_idDetalle;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_eliminar_producto`(
    IN p_idProducto INT
)
BEGIN

    DELETE FROM productos
    WHERE idProducto = p_idProducto;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_filtrar_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_filtrar_productos`(
    IN p_categoria INT,
    IN p_marca INT,
    IN p_precioMin DECIMAL(10,2),
    IN p_precioMax DECIMAL(10,2)
)
BEGIN

    SELECT
        *
    FROM productos
    WHERE idCategoria = p_categoria
    AND idMarca = p_marca
    AND precio BETWEEN p_precioMin AND p_precioMax;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listar_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_listar_productos`()
BEGIN

    SELECT
        p.idProducto,
        p.nombreProducto,
        p.descripcion,
        p.precio,
        p.stock,
        p.descuento,
        p.garantia,
        p.imagen,
        c.nombreCategoria,
        m.nombreMarca
    FROM productos p
    INNER JOIN categorias c
        ON p.idCategoria = c.idCategoria
    INNER JOIN marcas m
        ON p.idMarca = m.idMarca
    WHERE p.estado = TRUE;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listar_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_listar_usuarios`()
BEGIN

    SELECT
        u.idUsuario,
        u.nombres,
        u.apellidos,
        u.email,
        r.nombreRol
    FROM usuarios u
    INNER JOIN roles r
        ON u.idRol = r.idRol;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_login` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_login`(
    IN p_email VARCHAR(120),
    IN p_clave VARCHAR(255)
)
BEGIN

    SELECT
        u.idUsuario,
        u.nombres,
        u.apellidos,
        u.email,
        u.telefono,
        u.direccion,
        r.nombreRol
    FROM usuarios u
    INNER JOIN roles r
        ON u.idRol = r.idRol
    WHERE u.email = p_email
    AND u.clave = p_clave
    AND u.estado = TRUE;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_recuperar_password` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_recuperar_password`(
    IN p_email VARCHAR(120),
    IN p_nuevaClave VARCHAR(255)
)
BEGIN

    UPDATE usuarios
    SET clave = p_nuevaClave
    WHERE email = p_email;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_envio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_registrar_envio`(
    IN p_idPedido INT,
    IN p_empresa VARCHAR(100),
    IN p_costo DECIMAL(10,2),
    IN p_tracking VARCHAR(100)
)
BEGIN

    INSERT INTO envios(
        idPedido,
        empresaEnvio,
        costoEnvio,
        numeroTracking,
        estadoEnvio,
        fechaEnvio
    )
    VALUES(
        p_idPedido,
        p_empresa,
        p_costo,
        p_tracking,
        'Enviado',
        NOW()
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_pago` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_registrar_pago`(
    IN p_idPedido INT,
    IN p_plataforma VARCHAR(50),
    IN p_codigo VARCHAR(100),
    IN p_monto DECIMAL(10,2)
)
BEGIN

    INSERT INTO pagos(
        idPedido,
        plataformaPago,
        codigoTransaccion,
        monto,
        estadoPago
    )
    VALUES(
        p_idPedido,
        p_plataforma,
        p_codigo,
        p_monto,
        'Pagado'
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_registrar_usuario`(
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_email VARCHAR(120),
    IN p_clave VARCHAR(255),
    IN p_telefono VARCHAR(20),
    IN p_direccion VARCHAR(200)
)
BEGIN

    INSERT INTO usuarios(
        nombres,
        apellidos,
        email,
        clave,
        telefono,
        direccion,
        idRol
    )
    VALUES(
        p_nombres,
        p_apellidos,
        p_email,
        p_clave,
        p_telefono,
        p_direccion,
        2
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporte_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_reporte_productos`()
BEGIN

    SELECT
        nombreProducto,
        stock,
        precio
    FROM productos;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporte_ventas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_reporte_ventas`()
BEGIN

    SELECT
        idPedido,
        fechaPedido,
        total,
        estadoPedido
    FROM pedidos;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ver_carrito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_ver_carrito`(
    IN p_idCarrito INT
)
BEGIN

    SELECT
        p.nombreProducto,
        dc.cantidad,
        dc.precio,
        dc.subtotal
    FROM detalle_carrito dc
    INNER JOIN productos p
        ON dc.idProducto = p.idProducto
    WHERE dc.idCarrito = p_idCarrito;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ver_comentarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_ver_comentarios`(
    IN p_idProducto INT
)
BEGIN

    SELECT
        u.nombres,
        c.comentario,
        c.calificacion,
        c.fechaComentario
    FROM comentarios c
    INNER JOIN usuarios u
        ON c.idUsuario = u.idUsuario
    WHERE c.idProducto = p_idProducto;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ver_pedidos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`adminTec`@`%` PROCEDURE `sp_ver_pedidos`(
    IN p_idUsuario INT
)
BEGIN

    SELECT
        *
    FROM pedidos
    WHERE idUsuario = p_idUsuario;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-06-12 10:39:10
