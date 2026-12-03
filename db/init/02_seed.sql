-- GHOSH · Datos iniciales limpios para desarrollo, demostración FEFO y despliegue en Azure
BEGIN;

INSERT INTO rol (nombre) VALUES ('cliente'), ('ventas'), ('bodega'), ('gerencia')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO estado_pedido (nombre)
VALUES ('pendiente'), ('aceptado'), ('preparado'), ('despachado'), ('entregado'), ('cancelado'), ('expirado')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO correlativo (tipo_documento, ultimo_numero) VALUES ('nota_venta', 0)
ON CONFLICT (tipo_documento) DO NOTHING;

INSERT INTO estado_reserva (nombre) VALUES ('vigente'), ('consumida'), ('liberada'), ('expirada')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO tipo_movimiento (nombre) VALUES ('recepcion'), ('reserva'), ('despacho'), ('cancelacion'), ('ajuste')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO bodega (nombre) VALUES ('Bodega Central Talca')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO categoria (nombre)
VALUES ('Abarrotes'), ('Lácteos'), ('Bebidas'), ('Congelados'), ('Snacks'), ('Lista de precios')
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO unidad_comercial (nombre, decimales)
VALUES ('unidad', 0), ('caja', 0), ('kilo', 3), ('litro', 2)
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO usuario (id_rol, nombre, correo, password_hash) VALUES
 ((SELECT id_rol FROM rol WHERE nombre='cliente'), 'Cliente Demo',  'cliente@demo.cl',  'hash_demo'),
 ((SELECT id_rol FROM rol WHERE nombre='bodega'),  'Bodega Demo',   'bodega@demo.cl',   'hash_demo'),
 ((SELECT id_rol FROM rol WHERE nombre='ventas'),  'Ventas Demo',   'ventas@demo.cl',   'hash_demo'),
 ((SELECT id_rol FROM rol WHERE nombre='gerencia'),'Gerencia Demo', 'gerencia@demo.cl', 'hash_demo')
ON CONFLICT (correo) DO NOTHING;

INSERT INTO cliente_frecuente (nombre_local, direccion) VALUES
 ('Minimarket Don Pepe', 'Talca'),
 ('Almacén La Esquina', 'Curicó'),
 ('Botillería El Maule', 'Linares')
ON CONFLICT DO NOTHING;

INSERT INTO producto (
    sku, codigo_b, nombre, peso, id_categoria, id_unidad,
    precio_vigente, unidades_por_caja, requiere_trazabilidad, umbral_stock_critico,
    activo, eliminado
) VALUES
('TKA311001901', '7804610400037', 'ATUN LOMITO EN AGUA', 0.1700, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 940.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA311001902', '7804610400020', 'ATUN LOMITO EN ACEITE', 0.1700, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 940.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA311002004', '7804610401256', 'MANTEQUILLA DE MANI', 0.3400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1425.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311002003', '6972102831247', 'MANTEQUILLA DE MANI CROCANTE', 0.3400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1425.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311002002', '6972102831674', 'MANTEQUILLA DE MANI CHOCOLATE', 0.3400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1425.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311002005', '7804610400853', 'CREMA DE COCO', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1340.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311002006', '7804610400860', 'BATIDO DE COCO', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1150.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311002007', '7804610400365', 'LECHE CONDENSADA', 0.3900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 915.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA311002008', '7804610400341', 'LECHE EVAPORADA', 0.3900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 685.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA311002999', '7804610401720', 'LENTEJAS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 635.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003000', '7804610400938', 'POROTOS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 665.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003001', '7804610401263', 'POROTOS NEGROS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 665.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003002', '7804610400945', 'GARBANZOS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 665.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003003', '7804610400662', 'SURTIDO VEGETAL', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 665.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003004', '7804610400679', 'ARVEJAS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 535.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003005', '7804610400648', 'PIMENTON ENTERO', 0.7900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2050.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311003017', NULL, 'PIMENTON ENTERO', 2.9000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5040.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311003007', '7804610400068', 'CHOCLITO PARA COCKTAIL', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1175.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003008', '7804610400655', 'CHOCLO GRANO', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 665.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003009', '7804610401102', 'ESPARRAGOS VERDES', 0.3300, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1790.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311003010', '7804610401706', 'COCTEL DE FRUTAS  24X425g', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1090.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311003011', '7804610400488', 'COCTEL DE FRUTAS  12X820g', 0.8200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1930.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311003012', '7804610400587', 'COCTEL DE FRUTAS', 3.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7000.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311003016', '7804610401157', 'CORAZON ALCACHOFA', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2190.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311003020', '7804610401096', 'ESPARRAGOS BLANCOS', 0.3300, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1790.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311003021', '7804610401201', 'FRASCOS FONDO ALCACHOFA', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3900.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311004007', '7804610400112', 'JUREL EN AGUA Y SAL', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 839.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311006105', '7804610400006', 'PALMITO ENTERO', 0.8000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3600.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311006106', '7804610400129', 'PALMITO ENTERO', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1915.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311006111', '7804610400501', 'PALMITO EN MITADES', 0.8000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2800.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311006107', '7804610400143', 'PALMITO EN RODAJAS', 0.8000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2650.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311006108', '7804610400136', 'PALMITO EN RODAJAS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1427.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311006109', '7804610402376', 'PALMITO EN TROZOS', 0.8000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2100.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311006110', '7804610402383', 'PALMITO EN TROZOS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1165.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA31100701', '7804610400198', 'CHAMPIÑONES LAMINADOS', 2.8400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3900.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA31100702', '7804610400181', 'CHAMPIÑONES ENTEROS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1060.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA31100703', '7804610400174', 'CHAMPIÑONES ENTEROS', 0.1840, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 620.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA31100704', '7804610400211', 'CHAMPIÑONES ENTEROS', 2.8400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7200.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA31100705', '7804610400624', 'CHAMPIÑONES LAMINADOS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 650.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311007205', '7804610402635', 'PIÑA EN RODAJA', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1403.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311007206', '7804610402451', 'PIÑA EN RODAJA', 0.8500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2100.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007218', '7804610400372', 'PIÑA EN RODAJA', 3.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7150.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311007219', '7804610400389', 'PINA EN CUBITOS', 3.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5880.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311007208', '7804610402024', 'PIÑA EN CUBITOS', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1180.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311007207', '7804610402031', 'PIÑA EN CUBITOS', 0.8500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1810.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007209', '7804610401287', 'FRASCO MARRASQUINO ROJO', 0.2400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1590.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007213', '7804610402604', 'FRASCO MARRASQUINO ROJO 680 GR', 0.7370, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3900.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007220', '7804610402567', 'FRASCO MERMELADA DAMASCO', 0.2200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007221', '7804610402574', 'FRASCO MERMELADA DURAZNO', 0.2200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007222', '7804610402581', 'FRASCO MERMELADA FRUTILLA', 0.2200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007223', '7804610402598', 'FRASCO MERMELADA MORA', 0.2200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007210', '7804610400600', 'PAPAYA AL JUGO DISPLAY', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5600.00, 20, FALSE, 0.000, TRUE, FALSE),
('TKA311007211', '7804610401317', 'FRASCO MARRASQUINO VERDE', 0.2400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1590.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311007212', '7804610401300', 'CEREZAS SIN CAROZO', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1950.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008007', '7804610400150', 'DURAZNOS EN MITADES', 0.5670, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1150.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008008', '7804610400167', 'DURAZNOS EN MITADES', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 800.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008009', '7804610400433', 'DURAZNOS EN CUBITOS', 0.5670, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 933.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008010', '7804610400426', 'DURAZNOS EN CUBITOS', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 795.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008011', '7804610400532', 'DURAZNOS EN MITADES', 3.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5290.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311008012', '7804610400525', 'DURAZNOS EN CUBITOS', 3.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 4195.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311008013', '7804610400570', 'DURAZNOS EN MITADES', 0.8200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1550.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311008014', '7804610401539', 'DURAZNO EN CUBITOS', 0.8200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1330.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311008024', '7804610401492', 'DURAZNO MITAD SANTE', 0.4100, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 950.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311008025', '7804610401508', 'DURAZNO MITAD SANTE', 0.8200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1750.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311008026', '7804610401515', 'DURAZNO MITAD SANTE', 3.0500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5850.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311009001', '7804610401386', 'SALSA DE TOMATE TETRAPACK 12x500G', 0.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 580.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA311009030', '7804610401652', 'SALSA DE TOMATES NATURAL', 0.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 290.00, 36, FALSE, 0.000, TRUE, FALSE),
('TKA311009031', '7804610401669', 'SALSA DE TOMATES ITALIANA', 0.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 290.00, 36, FALSE, 0.000, TRUE, FALSE),
('TKA311009002', '7804610401423', 'TOMATES PICADOS 24x400G   D', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 980.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA311009003', '7804610401430', 'TOMATES PICADOS 6x2500G', 2.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5170.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311009005', '7804610401409', 'TOMATES PELADOS 6x2500G', 2.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5200.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311009006', NULL, 'DOBLE CONCENTRADO TOMATES 6X2200G', 2.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3900.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA311009007', NULL, 'DE PULPA FINA DE TOMATE 1X10', 10.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 9600.00, 1, FALSE, 0.000, TRUE, FALSE),
('TKA311009020', '7804610401522', 'SALSA TOMATE TRIPLE CONCENTRADO', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2150.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA312001901', '7804610400754', 'CHORITO NATURAL', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 969.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001902', '7804610400747', 'CHORITO NATURAL', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2430.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001903', '7804610400730', 'CHORITO EN ACEITE', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001904', '7804610400723', 'CHORITO EN ACEITE', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2580.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001905', '7804610400716', 'CHOLGA NATURAL', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1390.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001906', '7804610400686', 'CHOLGA NATURAL', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2790.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001907', '7804610400709', 'CHOLGA ACEITE', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1440.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001908', '7804610400693', 'CHOLGA ACEITE', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2500.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001909', '7804610400785', 'SURTIDO DE MARISCO', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1440.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001910', '7804610400778', 'SURTIDO DE MARISCO', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2580.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001911', '7804610400761', 'PAILA MARINA', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1990.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA312001912', '7804610400839', 'ALMEJA NATURAL', 0.1900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1510.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA312001913', '7804610400822', 'ALMEJA NATURAL', 0.4250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2870.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313000', '7804610401171', 'ACEITE DE COCO EXTRA VIRGEN', 0.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5400.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313002', '7804609780027', 'ACETO BALSAMICO Terra Santa.', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1490.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313004', '7804609780034', 'ACETO BALSAMICO Terra Santa.', 0.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2700.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313007', '7804609780072', 'ACETO BALSAMICO Terra Santa.', 5.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 21000.00, 2, FALSE, 0.000, TRUE, FALSE),
('TKA313008', '7804610400990', 'SALSA SOYA 150ML SUPERIOR', 0.1500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 630.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313009', '7804610400976', 'SALSA SOYA 150ML DARK', 0.1500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 670.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313010', '7804610401003', 'SALSA SOYA 750G SUPERIOR', 0.6200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1260.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313011', '7804610400983', 'SALSA SOYA 750G DARK', 0.6200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1380.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313012', '7804610401010', 'SALSA SOYA BIDON DARK', 1.8600, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3350.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313013', '7804610401348', 'SALSA TERIYAKI', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1600.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313014', '7804610401324', 'SALSA OSTRA', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1340.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313015', '7804610401331', 'SALSA BBQ', 0.2800, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1490.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313017', '7804610402123', 'SALSA SIRACHA', 0.4820, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2500.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313020', '7804610401270', 'ACEITE DE SESAMO', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3100.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313021', '7804610401294', 'TAHINI', 0.3400, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2520.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313030', '6972102833104', 'JENGIBRE ROSADO', 1.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2350.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA313031', NULL, 'JENGIBRE BLANCO', 1.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2350.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA313100', '7804610401553', 'ACEITE OLIVA 250x24 SANTÉ', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2700.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313101', '7804610401577', 'ACEITE OLIVA 500x15 SANTÉ', 0.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 4900.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313102', '7804610401584', 'ACEITE OLIVA 1LTx12 SANTÉ', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 9450.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313103', '7804610401591', 'ACEITE OLIVA 5LTx3 SANTÉ', 5.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 42000.00, 3, FALSE, 0.000, TRUE, FALSE),
('TKA313200', '7804610401560', 'ACEITE MARAVILLA 900x15 SANTÉ', 0.9000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1840.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA314001901', '7804610400877', 'SPAGUETTI 5', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 25, FALSE, 0.000, TRUE, FALSE),
('TKA314001902', '7804610400884', 'TALLARIN 77', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 25, FALSE, 0.000, TRUE, FALSE),
('TKA314001903', '7804610400907', 'ESPIRALES', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA314001904', '7804610400891', 'CORBATAS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA314001905', '7804610400914', 'QUIFAROS', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA314001906', '7804610400921', 'CANUTOS (RIGATONE)', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA314001907', '7804610401164', 'CABELLO DE ANGEL', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 410.00, 20, FALSE, 0.000, TRUE, FALSE),
('TKA314001921', '7804610401621', 'SPAGUETTI DE PALMITOS SANTÉ', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1430.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA314003001', '7804610401614', 'ARROZ GRADO 1 SANTÉ', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 920.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA314003010', '7804610401942', 'QUINOA REAL BLANCA SANTÉ', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1670.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA313025', '7804610401683', 'MANI SALADO ABRE FACIL 150GR', 0.1500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 924.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA315005001', '7804610401713', 'ERITRITOL 10 X 500 GR', 0.5000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3600.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA313040', '7804610402062', 'CAJA PANKO BLANCO 1 KILO', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2790.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA313041', '7804610402048', 'CAJA PANKO AMARILLO 1 KILO', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2790.00, 10, FALSE, 0.000, TRUE, FALSE),
('TKA313042', '7804610402727', 'CAJA PANKO BLANCO 250G', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 840.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313043', '7804610402710', 'CAJA PANKO AMARILLO 250G', 0.2500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 840.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA313052', '7804610402086', 'CAJA NORI PREMIUM 48 X 100', 0.2800, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7600.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA313053', '7804610402093', 'CAJA NORI NORMAL  48 X 100', 0.2800, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 10000.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA313032', '6972102835535', 'WASABI  1 X 10', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7850.00, 10, FALSE, 0.000, TRUE, FALSE),
('BIO4KL', '7798177480802', 'ARENA SANIT GATOS 4K  LAVANDA', 4.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2050.00, 5, FALSE, 0.000, TRUE, FALSE),
('TKA320003001', '7804610402130', 'ESPONJA MULTIUSO (4 UNIDADES)', 0.0460, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 420.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003010', '7804610402147', 'VIRUTILLA FINA (4 UNIDADES)', 0.0280, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 235.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003011', '7804610402154', 'VIRUTILLA CON JABON (4 UNIDADES)', 0.0280, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 333.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003012', '7804610402178', 'VIRUTILLA ESPIRAL PLATEADA (3 UNIDADES)', 0.0790, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 503.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003013', '7804610402185', 'VIRUTILLA ESPIRAL DORADA (3 UNIDADES)', 0.0790, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1350.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003020', '7804610402192', 'GUANTES (1 PAR)', 0.0760, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 653.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003030', '7804610402208', 'PAÑO ESPONJA (3 UNIDADES)', 0.1200, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1000.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003031', '7804610402215', 'PAÑO DE SECADO 57X50 (4 UNIDADES)', 0.2040, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1250.00, 20, FALSE, 0.000, TRUE, FALSE),
('TKA320003033', '7804610402406', 'PAÑO DE SECADO 38X38 (3 UNIDADES)', 0.0875, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 670.00, 40, FALSE, 0.000, TRUE, FALSE),
('TKA320003032', '7804610402161', 'TRAPERO C/OJAL (1 UNIDAD)', 0.0760, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 670.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003095', '7804610402611', 'CEPILLO QUITA PELUSA ROLLER LIMPIADOR', 0.0900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 640.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA320003040', '7804610402222', 'PALA (1 UNIDAD)', 0.3375, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1170.00, 40, FALSE, 0.000, TRUE, FALSE),
('TKA320003041', '7804610402239', 'ESCOBiILLON (1 UNIDAD)', 0.2188, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 920.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA320003070', '7804610402321', 'FILM PLASTICO 48 X 30 MT', 0.1500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 750.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA320003071', '7804610402338', 'FILM PLASTICO 30 X 70 MT', 0.2540, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1210.00, 30, FALSE, 0.000, TRUE, FALSE),
('TKA320003075', '7804610402345', 'FILM PLASTICO 6 X 300 MT', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 4950.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003079', '7804610402352', 'FILM PLASTICO  6 X 700 MT', 2.1000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 10000.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003081', NULL, 'FILM PLASTICO  1 X 45CM X 1400 MT', 4.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 27500.00, 1, FALSE, 0.000, TRUE, FALSE),
('TKA320003084', '7804610402512', 'PAPEL ALUMINIO 48 X 5 MT', 0.1500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 630.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA320003085', '7804610402529', 'PAPEL ALUMINIO 48 X 7,5 MT', 0.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 810.00, 48, FALSE, 0.000, TRUE, FALSE),
('TKA320003086', '7804610402536', 'PAPEL ALUMINIO 24 X 15 MT', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1399.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA320003087', '7804610102628', 'PAPEL ALUMINIO 6 X 100 MT', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 7520.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003088', '7804610402543', 'PAPEL ALUMINIO 6 X 100 MT PREMIUM', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 10900.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003076', '7804610402369', 'FILM PLASTICO SUSHI 12 X 300 MT', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 4050.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA320003080', '7804610402307', 'STRECH FILM TRANSPARENTE 6 X 2 KILOS', 2.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5000.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003065', NULL, 'STRECH FILM NEGRO 6 X 2 KILOS', 2.2000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 5800.00, 6, FALSE, 0.000, TRUE, FALSE),
('TKA320003090', '7804610402314', 'CINTA EMBALAJE 24 X 300 MT', 0.6500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2430.00, 24, FALSE, 0.000, TRUE, FALSE),
('TKA320003091', '7804610402499', 'CINTA EMBALAJE 36 X 100 MT', 0.3250, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 905.00, 36, FALSE, 0.000, TRUE, FALSE),
('TKA320003034', '7804610402468', 'TRAPERO HUMEDO DESINFECTANTE 1 X 12', 0.3500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1175.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA320003044', '7804610402475', 'PERROS PARA ROPA DE BAMBU 1 X 200', 0.0500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 335.00, 200, FALSE, 0.000, TRUE, FALSE),
('TKA320003094', '7804610402642', 'PAPEL MULTIUSO HOJA CARTA 500 HOJAS X 5', 11.7000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 3525.00, 5, FALSE, 0.000, TRUE, FALSE),
('TKA320003037', '7804610402659', 'TOALLITA HUMEDA C/TAPA 80 UNID X 12', 0.4000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 745.00, 12, FALSE, 0.000, TRUE, FALSE),
('TKA320003049', '7804610402444', 'BOLSA BASURA 43X45 (20 UNIDADES) 14 M', 0.1120, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 315.00, 100, FALSE, 0.000, TRUE, FALSE),
('TKA320003050', '7804610402246', 'BOLSA BASURA 50X55 (10 UNIDADES) 17 M', 0.0900, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 240.00, 100, FALSE, 0.000, TRUE, FALSE),
('TKA320003051', '7804610402253', 'BOLSA BASURA 50X70 (10 UNIDADES) 19 M', 0.1360, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 350.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003052', '7804610402260', 'BOLSA BASURA 70X90 (10 UNIDADES) 21 M', 0.2420, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 680.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003053', '7804610402277', 'BOLSA BASURA 80X110 (10 UNIDADES) 23 M', 0.3770, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1030.00, 50, FALSE, 0.000, TRUE, FALSE),
('TKA320003054', '7804610402284', 'BOLSA BASURA 80X120 (10 UNIDADES) 30 M', 0.5420, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1420.00, 40, FALSE, 0.000, TRUE, FALSE),
('TKA320003056', '7804610402550', 'BOLSA BASURA 100X120 (10 UNIDADES) 30 M', 0.7500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1750.00, 20, FALSE, 0.000, TRUE, FALSE),
('TKA320003055', '7804610402291', 'BOLSA BASURA 110X120 (5 UNIDADES) 70 M', 0.8500, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 2300.00, 20, FALSE, 0.000, TRUE, FALSE),
('TKA313201', NULL, 'ACEITE DE CANOLA 1LTx15 SANTÉ', 1.0000, (SELECT id_categoria FROM categoria WHERE nombre = 'Lista de precios'), (SELECT id_unidad FROM unidad_comercial WHERE nombre = 'unidad'), 1190.00, 15, FALSE, 0.000, TRUE, FALSE)
ON CONFLICT (sku) WHERE eliminado = FALSE DO NOTHING;

INSERT INTO auditoria_catalogo
    (id_producto, sku_producto, nombre_producto, accion, id_usuario, nombre_usuario, motivo, fecha)
SELECT
    p.id_producto,
    p.sku,
    p.nombre,
    'alta',
    u.id_usuario,
    u.nombre,
    'Producto incluido en carga inicial limpia del catálogo',
    ((CURRENT_DATE - 84)::timestamp + INTERVAL '08:00:00') AT TIME ZONE 'America/Santiago'
FROM producto p
JOIN usuario u ON u.correo = 'bodega@demo.cl'
WHERE p.eliminado = FALSE AND p.activo = TRUE
ORDER BY p.id_producto;

WITH lotes_generados AS (
    INSERT INTO lote
        (id_producto, id_bodega, codigo_lote, fecha_recepcion, fecha_vencimiento, cantidad_fisica)
    SELECT
        p.id_producto,
        b.id_bodega,
        'LOTE-' || p.sku || '-0' || gs.n,
        CURRENT_DATE - ((5 - gs.n) * 21),
        CURRENT_DATE + (gs.n * 21),
        CASE
            WHEN p.unidades_por_caja > 1 THEN (20 * p.unidades_por_caja)::numeric(12,3)
            ELSE 10::numeric(12,3)
        END
    FROM producto p
    CROSS JOIN generate_series(1, 5) AS gs(n)
    JOIN bodega b ON b.nombre = 'Bodega Central Talca'
    WHERE p.eliminado = FALSE AND p.activo = TRUE
    ORDER BY p.id_producto, gs.n
    RETURNING id_lote, id_producto, codigo_lote, fecha_recepcion, cantidad_fisica
)
INSERT INTO movimiento_inventario
    (id_lote, id_tipo, id_usuario, cantidad, fecha, motivo)
SELECT
    lg.id_lote,
    tm.id_tipo,
    u.id_usuario,
    lg.cantidad_fisica,
    (lg.fecha_recepcion::timestamp + INTERVAL '09:00:00') AT TIME ZONE 'America/Santiago',
    LEFT(
        'Recepción inicial lote ' || lg.codigo_lote || ' (' ||
        CASE WHEN p.unidades_por_caja > 1 THEN '20 cajas' ELSE '10 unidades' END || ')',
        200
    )
FROM lotes_generados lg
JOIN producto p ON p.id_producto = lg.id_producto
JOIN tipo_movimiento tm ON tm.nombre = 'recepcion'
JOIN usuario u ON u.correo = 'bodega@demo.cl'
ORDER BY lg.id_lote;

COMMIT;
