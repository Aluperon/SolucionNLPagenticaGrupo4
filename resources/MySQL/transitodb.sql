/*
Navicat MySQL Data Transfer

Source Server         : MySQL8_Local
Source Server Version : 80043
Source Host           : localhost:3308
Source Database       : transitodb

Target Server Type    : MYSQL
Target Server Version : 80043
File Encoding         : 65001

Date: 2025-11-07 20:50:58
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `eventos_trafico`
-- ----------------------------
DROP TABLE IF EXISTS `eventos_trafico`;
CREATE TABLE `eventos_trafico` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ubicacion` point NOT NULL,
  `latitud` decimal(10,8) NOT NULL,
  `longitud` decimal(11,8) NOT NULL,
  `descripcion` text,
  `tipo_evento` varchar(50) DEFAULT NULL,
  `sentimiento` varchar(20) DEFAULT NULL,
  `severidad` int DEFAULT NULL,
  `timestamp_reporte` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  SPATIAL KEY `ubicacion` (`ubicacion`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of eventos_trafico
-- ----------------------------
INSERT INTO `eventos_trafico` VALUES ('1', 0x0000000001010000006A4DF38E538051C0EA95B20C717C3240, '18.48610000', '-70.00510000', 'Accidente grave en la 27 de Febrero, tráfico detenido.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 12:34:41');
INSERT INTO `eventos_trafico` VALUES ('2', 0x0000000001010000004182E2C7987B51C062105839B4783240, '18.47150000', '-69.93120000', 'Congestión moderada cerca del puerto. Precaución.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 12:34:41');
INSERT INTO `eventos_trafico` VALUES ('3', 0x00000000010100000033333333338351C00000000000803240, '18.50000000', '-70.05000000', 'La ruta está despejada y fluida en la salida oeste.', 'FLUJO NORMAL', 'POSITIVO', '1', '2025-11-05 12:34:41');
INSERT INTO `eventos_trafico` VALUES ('4', 0x00000000010100000097F1FD25C97B51C05964896E8B7C3240, '18.48650256', '-69.93415212', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 15:42:14');
INSERT INTO `eventos_trafico` VALUES ('5', 0x00000000010100000017EB875EF07B51C0EBB08F7BFA7C3240, '18.48819706', '-69.93654598', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 15:42:17');
INSERT INTO `eventos_trafico` VALUES ('6', 0x000000000101000000E9A390F4357C51C0F8D87E9D2A783240, '18.46940026', '-69.94079317', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 15:42:21');
INSERT INTO `eventos_trafico` VALUES ('7', 0x00000000010100000076F69DCF6F8351C0B6987BF7D2783240, '18.47196910', '-70.05369940', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 15:42:27');
INSERT INTO `eventos_trafico` VALUES ('8', 0x0000000001010000009C52ACA57B7C51C0BF6274DAD8783240, '18.47205892', '-69.94504682', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 15:42:30');
INSERT INTO `eventos_trafico` VALUES ('9', 0x00000000010100000035AEA140B87B51C04A29A722047B3240, '18.48053185', '-69.93312088', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 15:42:33');
INSERT INTO `eventos_trafico` VALUES ('10', 0x000000000101000000D69C4E78277C51C08E45265E0D7E3240, '18.49239148', '-69.93990905', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 15:42:36');
INSERT INTO `eventos_trafico` VALUES ('11', 0x0000000001010000005539649B237D51C0D26B237682813240, '18.50589693', '-69.95529828', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 15:42:40');
INSERT INTO `eventos_trafico` VALUES ('12', 0x0000000001010000009E400B01DC7F51C04BAAFDD8697C3240, '18.48599011', '-69.99780298', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 15:42:45');
INSERT INTO `eventos_trafico` VALUES ('13', 0x000000000101000000A6286471AB7A51C039CB0D7EEC7D3240, '18.49188984', '-69.91671405', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 15:42:48');
INSERT INTO `eventos_trafico` VALUES ('14', 0x0000000001010000001653953A147B51C0208C241BA07D3240, '18.49072427', '-69.92310967', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 15:42:54');
INSERT INTO `eventos_trafico` VALUES ('15', 0x0000000001010000008736AD88548351C09334DC50A7723240, '18.44786554', '-70.05203454', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '2', '2025-11-05 15:43:00');
INSERT INTO `eventos_trafico` VALUES ('16', 0x0000000001010000001B8BCA6D9A7C51C0A002282CEA733240, '18.45279194', '-69.94692559', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 15:43:05');
INSERT INTO `eventos_trafico` VALUES ('17', 0x0000000001010000007663D36F8C7B51C0F762AF7DE27E3240, '18.49564348', '-69.93044658', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 15:43:11');
INSERT INTO `eventos_trafico` VALUES ('18', 0x00000000010100000031147B7C768251C08A7AFF08AA753240, '18.45962578', '-70.03848183', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '2', '2025-11-05 17:36:17');
INSERT INTO `eventos_trafico` VALUES ('19', 0x000000000101000000ABE693721E8451C0FF9DA084FD753240, '18.46089963', '-70.06435837', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 17:36:22');
INSERT INTO `eventos_trafico` VALUES ('20', 0x000000000101000000EBB73AE5438251C0B795EABF5F713240, '18.44286727', '-70.03539401', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 17:36:26');
INSERT INTO `eventos_trafico` VALUES ('21', 0x000000000101000000B03C14D8F17D51C0DBE46ED018823240, '18.50819113', '-69.96788599', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 17:36:31');
INSERT INTO `eventos_trafico` VALUES ('22', 0x0000000001010000003DF932691B7F51C0B79BA0DD237B3240, '18.48101602', '-69.98604803', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 17:36:36');
INSERT INTO `eventos_trafico` VALUES ('23', 0x0000000001010000000DA961DDF87F51C0A82E9F56C7793240, '18.47569791', '-69.99956450', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 17:36:39');
INSERT INTO `eventos_trafico` VALUES ('24', 0x000000000101000000F93B3570F78351C02E914C640A733240, '18.44937732', '-70.06197744', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 17:36:44');
INSERT INTO `eventos_trafico` VALUES ('25', 0x000000000101000000B6573982EA7A51C0819B3994487C3240, '18.48548247', '-69.92056327', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 17:36:49');
INSERT INTO `eventos_trafico` VALUES ('26', 0x000000000101000000256D7518CC7B51C0239C3F46F3743240, '18.45683707', '-69.93433200', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 17:36:54');
INSERT INTO `eventos_trafico` VALUES ('27', 0x0000000001010000008AB99B925A7C51C0D08C629300783240, '18.46875878', '-69.94302812', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 17:36:59');
INSERT INTO `eventos_trafico` VALUES ('28', 0x000000000101000000A573D7A6AE8351C0A48B05C069723240, '18.44692612', '-70.05753490', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '2', '2025-11-05 17:37:04');
INSERT INTO `eventos_trafico` VALUES ('29', 0x0000000001010000007B3A229D5C8151C09F8CD9CB6C7D3240, '18.48994135', '-70.02127770', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 17:37:08');
INSERT INTO `eventos_trafico` VALUES ('30', 0x000000000101000000C194F247647D51C0678F24096B7F3240, '18.49772699', '-69.95924567', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 17:37:13');
INSERT INTO `eventos_trafico` VALUES ('31', 0x000000000101000000E35603C1D97C51C0D7CC8A5B15783240, '18.46907589', '-69.95079065', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 17:37:17');
INSERT INTO `eventos_trafico` VALUES ('32', 0x000000000101000000FF90CEF2EC7D51C0FA3327D0BE823240, '18.51072408', '-69.96758719', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 17:37:20');
INSERT INTO `eventos_trafico` VALUES ('33', 0x000000000101000000C931DD8EFC8151C06B7D9FD376743240, '18.45493815', '-70.03103992', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '2', '2025-11-05 17:37:24');
INSERT INTO `eventos_trafico` VALUES ('34', 0x000000000101000000AFF0A0F1D07C51C0F4C1F10ACF793240, '18.47581547', '-69.95025292', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 17:37:29');
INSERT INTO `eventos_trafico` VALUES ('35', 0x0000000001010000000E50F90E027C51C030669DBD3D833240, '18.51266084', '-69.93762564', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 17:37:34');
INSERT INTO `eventos_trafico` VALUES ('36', 0x0000000001010000000ADC92418F7B51C07BAE576CC57C3240, '18.48738744', '-69.93061866', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 17:37:39');
INSERT INTO `eventos_trafico` VALUES ('37', 0x000000000101000000DF8698496A8251C0E1C42EEAE5733240, '18.45272697', '-70.03773727', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 17:37:43');
INSERT INTO `eventos_trafico` VALUES ('38', 0x0000000001010000009268669A728251C0E64AC93AFE763240, '18.46481674', '-70.03824482', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '2', '2025-11-05 18:55:44');
INSERT INTO `eventos_trafico` VALUES ('39', 0x0000000001010000002B01A93F047D51C06D3590F5ED743240, '18.45675597', '-69.95338432', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 18:55:49');
INSERT INTO `eventos_trafico` VALUES ('40', 0x000000000101000000DF2CA35DD67A51C0BBCF0E1C08793240, '18.47277999', '-69.91933385', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 18:55:54');
INSERT INTO `eventos_trafico` VALUES ('41', 0x0000000001010000004555C438857C51C05EE37A6F317F3240, '18.49684808', '-69.94563121', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 18:55:58');
INSERT INTO `eventos_trafico` VALUES ('42', 0x00000000010100000032AA933F337C51C02B8EFEC4A87C3240, '18.48695022', '-69.94062795', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 18:56:04');
INSERT INTO `eventos_trafico` VALUES ('43', 0x0000000001010000000F2256455D7F51C0A466877FBA7D3240, '18.49112699', '-69.99006780', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 18:56:09');
INSERT INTO `eventos_trafico` VALUES ('44', 0x0000000001010000006C72CDFA708151C05F868A7137813240, '18.50475225', '-70.02252073', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 18:56:14');
INSERT INTO `eventos_trafico` VALUES ('45', 0x0000000001010000000CA8AB6E498151C0D697A90C5F793240, '18.47410659', '-70.02010695', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 18:58:19');
INSERT INTO `eventos_trafico` VALUES ('46', 0x000000000101000000F759EB7D688051C09EF81141C17F3240, '18.49904257', '-70.00637768', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 18:58:24');
INSERT INTO `eventos_trafico` VALUES ('47', 0x000000000101000000E86EA64DF27B51C0B61FE81FE7763240, '18.46446418', '-69.93666402', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 18:58:28');
INSERT INTO `eventos_trafico` VALUES ('48', 0x00000000010100000029DF043F6F7A51C025530059F2783240, '18.47244793', '-69.91303993', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 18:58:32');
INSERT INTO `eventos_trafico` VALUES ('49', 0x0000000001010000001B72D7D4927A51C041E4D2DF517C3240, '18.48562430', '-69.91521188', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 18:58:35');
INSERT INTO `eventos_trafico` VALUES ('50', 0x000000000101000000D049EEE18F7B51C0802C4E871C783240, '18.46918531', '-69.93065689', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 18:58:39');
INSERT INTO `eventos_trafico` VALUES ('51', 0x0000000001010000003F57C8B0687C51C0CA7EA5A1977B3240, '18.48278246', '-69.94388980', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 18:58:43');
INSERT INTO `eventos_trafico` VALUES ('52', 0x0000000001010000009710F217628251C0ABC1E6820E713240, '18.44162768', '-70.03723715', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 18:58:47');
INSERT INTO `eventos_trafico` VALUES ('53', 0x000000000101000000AB2E988B487F51C07475DB60497B3240, '18.48158841', '-69.98880281', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 18:58:50');
INSERT INTO `eventos_trafico` VALUES ('54', 0x000000000101000000FA408EF0478151C004CF837668783240, '18.47034398', '-70.02001585', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 19:17:42');
INSERT INTO `eventos_trafico` VALUES ('55', 0x0000000001010000000768EB34D77A51C031029E26AD7B3240, '18.48311082', '-69.91938518', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:17:45');
INSERT INTO `eventos_trafico` VALUES ('56', 0x000000000101000000CF1B0724597C51C0AF799DBB7E833240, '18.51365254', '-69.94294072', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:17:50');
INSERT INTO `eventos_trafico` VALUES ('57', 0x000000000101000000C48B6A6B607F51C0D175AB882D783240, '18.46944479', '-69.99025999', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 19:17:53');
INSERT INTO `eventos_trafico` VALUES ('58', 0x000000000101000000EE0360E8678051C0CF9D1078D87F3240, '18.49939680', '-70.00634202', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 19:17:59');
INSERT INTO `eventos_trafico` VALUES ('59', 0x000000000101000000F1F46FF0CD7D51C06A52094B637B3240, '18.48198384', '-69.96569453', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:03');
INSERT INTO `eventos_trafico` VALUES ('60', 0x00000000010100000042E5E22DB98051C093A4FB9CB97C3240, '18.48720723', '-70.01130244', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 19:18:07');
INSERT INTO `eventos_trafico` VALUES ('61', 0x000000000101000000E58FCA54A07B51C0D66082E6F4783240, '18.47248688', '-69.93166084', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 19:18:13');
INSERT INTO `eventos_trafico` VALUES ('62', 0x0000000001010000008A792A10267C51C0C75B5B8AB4783240, '18.47150483', '-69.93982319', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:17');
INSERT INTO `eventos_trafico` VALUES ('63', 0x000000000101000000707BD660EE7F51C040BFB011A17C3240, '18.48683272', '-69.99892446', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '4', '2025-11-05 19:18:24');
INSERT INTO `eventos_trafico` VALUES ('64', 0x0000000001010000003839490CA17B51C099BE25007D7C3240, '18.48628236', '-69.93170459', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:28');
INSERT INTO `eventos_trafico` VALUES ('65', 0x000000000101000000958B7885FE7C51C00FE8100AAC743240, '18.45575011', '-69.95303475', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 19:18:33');
INSERT INTO `eventos_trafico` VALUES ('66', 0x000000000101000000E099BE4D038151C0CBF57C4E257B3240, '18.48103800', '-70.01582664', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 19:18:38');
INSERT INTO `eventos_trafico` VALUES ('67', 0x0000000001010000001940B6A57A7D51C03C4E9FF618803240, '18.50038091', '-69.96061080', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:42');
INSERT INTO `eventos_trafico` VALUES ('68', 0x0000000001010000001C972E6E8C7F51C0AC4E312644803240, '18.50103987', '-69.99294619', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 19:18:46');
INSERT INTO `eventos_trafico` VALUES ('69', 0x0000000001010000003632A9F9E37A51C03ADBD0CFDE7F3240, '18.49949359', '-69.92016450', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:51');
INSERT INTO `eventos_trafico` VALUES ('70', 0x00000000010100000074484DAC857D51C032F54CC55E7E3240, '18.49363359', '-69.96128376', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:18:55');
INSERT INTO `eventos_trafico` VALUES ('71', 0x000000000101000000CCF2CBDE3D7D51C094102529CF793240, '18.47581727', '-69.95690126', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:18:58');
INSERT INTO `eventos_trafico` VALUES ('72', 0x00000000010100000097868A0E7D7B51C0259725513E773240, '18.46579463', '-69.92950786', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:19:03');
INSERT INTO `eventos_trafico` VALUES ('73', 0x00000000010100000055DD467F387F51C0D2980F69267B3240, '18.48105485', '-69.98782331', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 19:19:07');
INSERT INTO `eventos_trafico` VALUES ('74', 0x000000000101000000C4A200C4227C51C08241F830AC813240, '18.50653368', '-69.93962193', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:19:10');
INSERT INTO `eventos_trafico` VALUES ('75', 0x000000000101000000B72766CB348251C0245A33A2DB793240, '18.47600759', '-70.03447232', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 19:19:13');
INSERT INTO `eventos_trafico` VALUES ('76', 0x000000000101000000F6FFE2DDD98351C0C8206BC73F743240, '18.45409819', '-70.06017253', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 19:19:18');
INSERT INTO `eventos_trafico` VALUES ('77', 0x00000000010100000077567F751C7D51C004093C4B3A803240, '18.50088949', '-69.95486200', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:19:22');
INSERT INTO `eventos_trafico` VALUES ('78', 0x0000000001010000004A206621DE7B51C0DC550309777C3240, '18.48619133', '-69.93543277', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:19:27');
INSERT INTO `eventos_trafico` VALUES ('79', 0x000000000101000000023D27B2577F51C0C6AAD933637D3240, '18.48979496', '-69.98972753', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 19:19:31');
INSERT INTO `eventos_trafico` VALUES ('80', 0x0000000001010000008E2A359C457D51C07E6B388A217E3240, '18.49269928', '-69.95737367', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:19:36');
INSERT INTO `eventos_trafico` VALUES ('81', 0x0000000001010000006D639BF5AA8351C0DAEC0D983F773240, '18.46581412', '-70.05730953', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 19:19:38');
INSERT INTO `eventos_trafico` VALUES ('82', 0x000000000101000000EF22CB29707C51C0A95BE076E7833240, '18.51525062', '-69.94434590', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:19:41');
INSERT INTO `eventos_trafico` VALUES ('83', 0x000000000101000000E3F2E8E10B7B51C0583B428A2D7D3240, '18.48897614', '-69.92260025', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '2', '2025-11-05 19:19:47');
INSERT INTO `eventos_trafico` VALUES ('84', 0x00000000010100000067B5B990A77B51C04C7C42A9DE7D3240, '18.49167879', '-69.93210238', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:19:50');
INSERT INTO `eventos_trafico` VALUES ('85', 0x0000000001010000008D2E64F3538251C0AB63E50E3E713240, '18.44235318', '-70.03637395', 'Reporte de vehículo averiado en la vía, congestión leve.', 'CONGESTION', 'NEGATIVO', '3', '2025-11-05 19:19:56');
INSERT INTO `eventos_trafico` VALUES ('86', 0x000000000101000000BE651713F07B51C022B2130C487A3240, '18.47766185', '-69.93652799', 'Tráfico muy fluido hoy, gracias a la gestión de rutas.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:20:00');
INSERT INTO `eventos_trafico` VALUES ('87', 0x0000000001010000002D963608D67B51C0E5CC5A6987793240, '18.47472247', '-69.93493848', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:20:05');
INSERT INTO `eventos_trafico` VALUES ('88', 0x0000000001010000002A496E8D6F8051C036941B72E67F3240, '18.49961007', '-70.00680862', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 19:20:09');
INSERT INTO `eventos_trafico` VALUES ('89', 0x000000000101000000C07D9806E77B51C098126D3B42823240, '18.50882312', '-69.93597569', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:20:14');
INSERT INTO `eventos_trafico` VALUES ('90', 0x0000000001010000003D7B1A57C98051C008737B05117B3240, '18.48072848', '-70.01228883', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '3', '2025-11-05 19:20:18');
INSERT INTO `eventos_trafico` VALUES ('91', 0x0000000001010000006059F018847C51C0D173A473A27A3240, '18.47904132', '-69.94556259', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:20:22');
INSERT INTO `eventos_trafico` VALUES ('92', 0x00000000010100000021F6D45D407B51C027955E8731773240, '18.46559950', '-69.92580362', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:20:27');
INSERT INTO `eventos_trafico` VALUES ('93', 0x000000000101000000070B12A1467B51C064F4BCCB33763240, '18.46172784', '-69.92618586', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '3', '2025-11-05 19:20:33');
INSERT INTO `eventos_trafico` VALUES ('94', 0x00000000010100000002846253038151C01AFBD0973C7D3240, '18.48920583', '-70.01582799', 'Accidente en la autopista, se necesita policía. Eviten la zona.', 'ACCIDENTE', 'NEGATIVO', '5', '2025-11-05 19:20:39');
INSERT INTO `eventos_trafico` VALUES ('95', 0x0000000001010000008DE774FE017C51C07F3A2300897D3240, '18.49037171', '-69.93762170', 'Obra vial inesperada causando desvíos y quejas.', 'OBRAS', 'NEGATIVO', '4', '2025-11-05 19:20:42');
INSERT INTO `eventos_trafico` VALUES ('96', 0x0000000001010000003019EE78A17D51C06DDA91E569833240, '18.51333461', '-69.96298049', '¡Ruta libre! Llego a tiempo gracias a la info en tiempo real.', 'FLUJO NORMAL', 'NEGATIVO', '1', '2025-11-05 19:20:47');

-- ----------------------------
-- Table structure for `sugerencias`
-- ----------------------------
DROP TABLE IF EXISTS `sugerencias`;
CREATE TABLE `sugerencias` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_pelicula` varchar(50) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=181 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of sugerencias
-- ----------------------------
INSERT INTO `sugerencias` VALUES ('171', '226857', 'Endless Love', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('172', '109689', 'I Want You', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('173', '565426', 'To All the Boys: P.S. I Still Love You', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('174', '1100099', 'We Live in Time', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('175', '523607', 'Maestro', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('176', '585244', 'I Still Believe', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('177', '301875', 'Equals', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('178', '362045', 'Bajirao Mastani', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('179', '38117', 'Beastly', 'usuario_demo', '2025-11-07 20:37:12');
INSERT INTO `sugerencias` VALUES ('180', '228205', 'The Longest Ride', 'usuario_demo', '2025-11-07 20:37:12');

-- ----------------------------
-- Table structure for `ubicaciones`
-- ----------------------------
DROP TABLE IF EXISTS `ubicaciones`;
CREATE TABLE `ubicaciones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `lat` float DEFAULT NULL,
  `lon` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of ubicaciones
-- ----------------------------
