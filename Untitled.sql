CREATE TABLE `ROLES` (
  `id_rol` int PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(30) UNIQUE NOT NULL,
  `descripcion` varchar(200)
);

CREATE TABLE `USUARIOS` (
  `id_usuario` int PRIMARY KEY AUTO_INCREMENT,
  `id_usuario_aprobador` int,
  `nombre` varchar(120) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(20),
  `cargo` varchar(100),
  `estado_cuenta` varchar(20) NOT NULL COMMENT 'Pendiente, Activa, Inactiva',
  `fecha_creacion` datetime NOT NULL,
  `fecha_aprobacion` datetime
);

CREATE TABLE `CREDENCIALES_ACCESO` (
  `id_usuario` int PRIMARY KEY,
  `contrasena_hash` varchar(255) NOT NULL,
  `requiere_cambio_clave` boolean NOT NULL DEFAULT false,
  `bloqueado_hasta` datetime,
  `fecha_cambio_clave` datetime
);

CREATE TABLE `INTENTOS_ACCESO` (
  `id_intento` bigint PRIMARY KEY AUTO_INCREMENT,
  `id_usuario` int,
  `identificador_hash` varchar(64),
  `fecha_intento` datetime NOT NULL,
  `resultado` varchar(20) NOT NULL COMMENT 'Exitoso, Fallido, Bloqueado'
);

CREATE TABLE `EVALUADORES` (
  `id_usuario` int PRIMARY KEY,
  `tipo_vinculacion` varchar(20) NOT NULL COMMENT 'Empleado o Independiente',
  `numero_documento` varchar(30),
  `profesion` varchar(120),
  `acepta_datos` boolean NOT NULL DEFAULT false,
  `fecha_aceptacion` datetime
);

CREATE TABLE `USUARIO_ROL` (
  `id_usuario` int NOT NULL,
  `id_rol` int NOT NULL,
  `fecha_asignacion` datetime NOT NULL,
  `activo` boolean NOT NULL DEFAULT true,
  PRIMARY KEY (`id_usuario`, `id_rol`)
);

CREATE TABLE `PERMISOS` (
  `id_permiso` int PRIMARY KEY AUTO_INCREMENT,
  `codigo` varchar(80) UNIQUE NOT NULL,
  `descripcion` varchar(200)
);

CREATE TABLE `ROL_PERMISO` (
  `id_rol` int NOT NULL,
  `id_permiso` int NOT NULL,
  PRIMARY KEY (`id_rol`, `id_permiso`)
);

CREATE TABLE `EMPRESAS` (
  `id_empresa` int PRIMARY KEY AUTO_INCREMENT,
  `id_usuario_registro` int NOT NULL,
  `nit` varchar(20) UNIQUE NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text,
  `telefono_general` varchar(20),
  `correo_general` varchar(150),
  `activa` boolean NOT NULL DEFAULT true,
  `fecha_registro` datetime NOT NULL
);

CREATE TABLE `CONTACTOS_EMPRESA` (
  `id_contacto` int PRIMARY KEY AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `id_usuario` int UNIQUE COMMENT 'Opcional: cuando este contacto tiene una cuenta Usuario en la aplicacion',
  `nombre` varchar(120) NOT NULL,
  `cargo` varchar(100),
  `telefono` varchar(20),
  `correo` varchar(150),
  `es_principal` boolean NOT NULL DEFAULT false,
  `activo` boolean NOT NULL DEFAULT true
);

CREATE TABLE `VINCULACIONES_EMPRESA` (
  `id_vinculacion` int PRIMARY KEY AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_empresa` int NOT NULL,
  `tipo_acceso` varchar(35) NOT NULL COMMENT 'EvaluadorEmpleado, IndependienteCreador, UsuarioEmpresa',
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime
);

CREATE TABLE `SEDES` (
  `id_sede` int PRIMARY KEY AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `ciudad` varchar(100) NOT NULL,
  `telefono` varchar(20),
  `horario` varchar(150),
  `descripcion` varchar(200),
  `activa` boolean NOT NULL DEFAULT true
);

CREATE TABLE `SALONES` (
  `id_salon` int PRIMARY KEY AUTO_INCREMENT,
  `id_sede` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(200),
  `piso` varchar(20),
  `capacidad_puestos` int,
  `activo` boolean NOT NULL DEFAULT true
);

CREATE TABLE `AREAS` (
  `id_area` int PRIMARY KEY AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `activa` boolean NOT NULL DEFAULT true
);

CREATE TABLE `CARGOS` (
  `id_cargo` int PRIMARY KEY AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` varchar(30) NOT NULL COMMENT 'Operativo, Administrativo u Otro',
  `activo` boolean NOT NULL DEFAULT true
);

CREATE TABLE `PUESTOS_TRABAJO` (
  `id_puesto` int PRIMARY KEY AUTO_INCREMENT,
  `id_salon` int NOT NULL,
  `id_area` int,
  `id_cargo` int,
  `numero` int NOT NULL,
  `descripcion` text,
  `tipo` varchar(50),
  `ubicacion` varchar(200),
  `activo` boolean NOT NULL DEFAULT true
);

CREATE TABLE `RESERVAS` (
  `id_reserva` int PRIMARY KEY AUTO_INCREMENT,
  `id_salon` int NOT NULL,
  `id_usuario_registro` int NOT NULL,
  `codigo` varchar(20) UNIQUE NOT NULL,
  `fecha_programada` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `categoria` varchar(30) NOT NULL COMMENT 'Evaluacion inicial, Seguimiento, Reevaluacion',
  `estado` varchar(20) NOT NULL COMMENT 'Esperando, En cola, Finalizada, Cancelada',
  `descripcion` text,
  `notas` text,
  `motivo_cancelacion` text,
  `fecha_registro` datetime NOT NULL
);

CREATE TABLE `VISITAS` (
  `id_visita` int PRIMARY KEY AUTO_INCREMENT,
  `id_reserva` int UNIQUE NOT NULL,
  `id_evaluador` int NOT NULL,
  `inicio_real` datetime NOT NULL,
  `fin_real` datetime,
  `estado` varchar(20) NOT NULL COMMENT 'En curso, Finalizada',
  `notas` text
);

CREATE TABLE `HISTORIAL_ESTADOS` (
  `id_evento` bigint PRIMARY KEY AUTO_INCREMENT,
  `id_usuario_actor` int NOT NULL,
  `id_usuario_afectado` int,
  `id_reserva` int,
  `id_visita` int,
  `id_pendiente` int,
  `id_sugerencia` int,
  `estado_anterior` varchar(30),
  `estado_nuevo` varchar(30) NOT NULL,
  `motivo` text,
  `fecha_cambio` datetime NOT NULL
);

CREATE TABLE `EVALUACIONES` (
  `id_evaluacion` int PRIMARY KEY AUTO_INCREMENT,
  `id_visita` int NOT NULL,
  `id_puesto` int NOT NULL,
  `id_evaluador` int NOT NULL,
  `metodologia` varchar(20) NOT NULL DEFAULT 'RULA',
  `postura` varchar(200) NOT NULL,
  `criterio` varchar(50) NOT NULL,
  `motivo` text NOT NULL,
  `minutos_exposicion` int NOT NULL,
  `consentimiento_fotos` boolean NOT NULL,
  `observaciones` text,
  `fecha_evaluacion` datetime NOT NULL
);

CREATE TABLE `TIPOS_CONDICION` (
  `id_condicion` int PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(100) UNIQUE NOT NULL,
  `descripcion` varchar(200)
);

CREATE TABLE `EVALUACION_CONDICIONES` (
  `id_evaluacion` int NOT NULL,
  `id_condicion` int NOT NULL,
  `respuesta` boolean NOT NULL,
  PRIMARY KEY (`id_evaluacion`, `id_condicion`)
);

CREATE TABLE `FOTOGRAFIAS` (
  `id_fotografia` int PRIMARY KEY AUTO_INCREMENT,
  `id_evaluacion` int NOT NULL,
  `nombre_archivo` varchar(255) UNIQUE NOT NULL,
  `ruta_archivo` varchar(500) NOT NULL,
  `formato` varchar(10) NOT NULL COMMENT 'JPG, PNG',
  `tamano_bytes` bigint NOT NULL,
  `vista` varchar(30) NOT NULL,
  `descripcion` varchar(200),
  `fecha_subida` datetime NOT NULL
);

CREATE TABLE `ANALISIS_RULA` (
  `id_analisis` int PRIMARY KEY AUTO_INCREMENT,
  `id_fotografia` int NOT NULL,
  `id_evaluador` int NOT NULL,
  `lado` varchar(15) NOT NULL COMMENT 'Derecho o Izquierdo',
  `fecha_analisis` datetime NOT NULL
);

CREATE TABLE `SEGMENTOS_CORPORALES` (
  `id_segmento` int PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(50) UNIQUE NOT NULL,
  `grupo_rula` varchar(1) NOT NULL COMMENT 'A o B',
  `requiere_angulo` boolean NOT NULL
);

CREATE TABLE `MEDICIONES_CORPORALES` (
  `id_medicion` int PRIMARY KEY AUTO_INCREMENT,
  `id_analisis` int NOT NULL,
  `id_segmento` int NOT NULL,
  `p1_x` decimal(10,4),
  `p1_y` decimal(10,4),
  `p2_x` decimal(10,4),
  `p2_y` decimal(10,4),
  `p3_x` decimal(10,4),
  `p3_y` decimal(10,4),
  `angulo_grados` decimal(6,2),
  `puntos_segmento` int NOT NULL,
  `angulo_manual` boolean NOT NULL DEFAULT false
);

CREATE TABLE `AJUSTES_RULA` (
  `id_ajuste` int PRIMARY KEY AUTO_INCREMENT,
  `id_segmento` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `variacion_puntos` int NOT NULL
);

CREATE TABLE `ANALISIS_AJUSTES` (
  `id_analisis` int NOT NULL,
  `id_ajuste` int NOT NULL,
  `aplica` boolean NOT NULL,
  PRIMARY KEY (`id_analisis`, `id_ajuste`)
);

CREATE TABLE `FACTORES_RULA` (
  `id_analisis` int PRIMARY KEY,
  `postura_estatica` boolean NOT NULL,
  `postura_repetitiva` boolean NOT NULL,
  `repeticiones_minuto` int,
  `carga_kg` decimal(8,2),
  `tipo_esfuerzo` varchar(40),
  `fuerza_brusca` boolean NOT NULL DEFAULT false
);

CREATE TABLE `RESULTADOS_RULA` (
  `id_analisis` int PRIMARY KEY,
  `puntuacion_grupo_a` int NOT NULL,
  `puntuacion_grupo_b` int NOT NULL,
  `puntuacion_a_ajustada` int NOT NULL,
  `puntuacion_b_ajustada` int NOT NULL,
  `puntuacion_final` int NOT NULL,
  `fecha_calculo` datetime NOT NULL
);

CREATE TABLE `TABLA_RULA_A` (
  `id_combinacion_a` int PRIMARY KEY AUTO_INCREMENT,
  `puntos_brazo` int NOT NULL,
  `puntos_antebrazo` int NOT NULL,
  `puntos_muneca` int NOT NULL,
  `puntos_giro_muneca` int NOT NULL,
  `resultado_a` int NOT NULL
);

CREATE TABLE `TABLA_RULA_B` (
  `id_combinacion_b` int PRIMARY KEY AUTO_INCREMENT,
  `puntos_cuello` int NOT NULL,
  `puntos_tronco` int NOT NULL,
  `puntos_piernas` int NOT NULL,
  `resultado_b` int NOT NULL
);

CREATE TABLE `TABLA_RULA_C` (
  `id_combinacion_c` int PRIMARY KEY AUTO_INCREMENT,
  `puntuacion_a_ajustada` int NOT NULL,
  `puntuacion_b_ajustada` int NOT NULL,
  `puntuacion_final` int NOT NULL
);

CREATE TABLE `NIVELES_RIESGO` (
  `id_nivel` int PRIMARY KEY AUTO_INCREMENT,
  `nombre` varchar(30) UNIQUE NOT NULL,
  `color` varchar(20) NOT NULL,
  `puntaje_minimo` int NOT NULL,
  `puntaje_maximo` int NOT NULL,
  `accion` varchar(200) NOT NULL
);

CREATE TABLE `PENDIENTES_ARREGLO` (
  `id_pendiente` int PRIMARY KEY AUTO_INCREMENT,
  `id_analisis_origen` int NOT NULL,
  `id_analisis_cierre` int,
  `descripcion` text NOT NULL,
  `prioridad` varchar(20) NOT NULL,
  `fecha_limite` date,
  `estado` varchar(20) NOT NULL COMMENT 'Pendiente o Arreglado',
  `fecha_registro` datetime NOT NULL,
  `fecha_arreglo` datetime
);

CREATE TABLE `REGLAS_SUGERENCIA` (
  `id_regla` int PRIMARY KEY AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text NOT NULL,
  `tipo_sugerencia` varchar(40) NOT NULL,
  `activa` boolean NOT NULL DEFAULT true
);

CREATE TABLE `REGLA_CONDICIONES` (
  `id_regla` int NOT NULL,
  `id_condicion` int NOT NULL,
  `respuesta_esperada` boolean NOT NULL,
  PRIMARY KEY (`id_regla`, `id_condicion`)
);

CREATE TABLE `REGLA_SEGMENTOS` (
  `id_regla` int NOT NULL,
  `id_segmento` int NOT NULL,
  `operador` varchar(5) NOT NULL COMMENT '>=, <=, =, >, <',
  `umbral_puntos` int NOT NULL,
  PRIMARY KEY (`id_regla`, `id_segmento`)
);

CREATE TABLE `SUGERENCIAS` (
  `id_sugerencia` int PRIMARY KEY AUTO_INCREMENT,
  `id_analisis` int NOT NULL,
  `id_regla` int,
  `id_usuario_creador` int,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text NOT NULL,
  `tipo` varchar(40) NOT NULL,
  `origen` varchar(20) NOT NULL COMMENT 'Sistema o Evaluador',
  `prioridad` varchar(20) NOT NULL,
  `estado` varchar(20) NOT NULL COMMENT 'Pendiente, En proceso, Hecha',
  `fecha_limite` date,
  `activa` boolean NOT NULL DEFAULT true
);

CREATE INDEX `ix_usuarios_correo` ON `USUARIOS` (`correo`);

CREATE INDEX `INTENTOS_ACCESO_index_1` ON `INTENTOS_ACCESO` (`id_usuario`, `fecha_intento`);

CREATE UNIQUE INDEX `VINCULACIONES_EMPRESA_index_2` ON `VINCULACIONES_EMPRESA` (`id_usuario`, `id_empresa`, `fecha_inicio`);

CREATE UNIQUE INDEX `SEDES_index_3` ON `SEDES` (`id_empresa`, `nombre`);

CREATE UNIQUE INDEX `SALONES_index_4` ON `SALONES` (`id_sede`, `nombre`);

CREATE UNIQUE INDEX `AREAS_index_5` ON `AREAS` (`id_empresa`, `nombre`);

CREATE UNIQUE INDEX `CARGOS_index_6` ON `CARGOS` (`id_empresa`, `nombre`);

CREATE UNIQUE INDEX `PUESTOS_TRABAJO_index_7` ON `PUESTOS_TRABAJO` (`id_salon`, `numero`);

CREATE UNIQUE INDEX `RESERVAS_index_8` ON `RESERVAS` (`id_salon`, `fecha_programada`, `hora_inicio`);

CREATE UNIQUE INDEX `MEDICIONES_CORPORALES_index_9` ON `MEDICIONES_CORPORALES` (`id_analisis`, `id_segmento`);

CREATE UNIQUE INDEX `AJUSTES_RULA_index_10` ON `AJUSTES_RULA` (`id_segmento`, `nombre`);

CREATE UNIQUE INDEX `TABLA_RULA_A_index_11` ON `TABLA_RULA_A` (`puntos_brazo`, `puntos_antebrazo`, `puntos_muneca`, `puntos_giro_muneca`);

CREATE UNIQUE INDEX `TABLA_RULA_B_index_12` ON `TABLA_RULA_B` (`puntos_cuello`, `puntos_tronco`, `puntos_piernas`);

CREATE UNIQUE INDEX `TABLA_RULA_C_index_13` ON `TABLA_RULA_C` (`puntuacion_a_ajustada`, `puntuacion_b_ajustada`);

ALTER TABLE `ROLES` COMMENT = 'Administrador, Evaluador y Usuario. La matriz vigente asigna un rol por cuenta; multirrol es cambio solicitado que requiere validacion.';

ALTER TABLE `USUARIOS` COMMENT = 'No usar UNIQUE simple en correo: RF-029 permite nueva cuenta con correo anterior de cuenta inactiva. Implementar unicidad condicional para Activa/Pendiente.';

ALTER TABLE `CREDENCIALES_ACCESO` COMMENT = 'Datos tecnicos de autenticacion separados de datos personales. No guardar contrasenas en texto.';

ALTER TABLE `INTENTOS_ACCESO` COMMENT = 'Historial de intentos, incluso sin usuario encontrado. Los cinco fallos consecutivos se cuentan en el historial. Nunca se guarda la contrasena intentada.';

ALTER TABLE `EVALUADORES` COMMENT = 'Solo personas con rol Evaluador. Perfil 1:0..1 de USUARIOS.';

ALTER TABLE `USUARIO_ROL` COMMENT = 'Tabla puente N:M. Un usuario tiene varios roles; el mismo rol puede pertenecer a muchos usuarios. No duplicar el rol en USUARIOS.';

ALTER TABLE `PERMISOS` COMMENT = 'Ejemplos: usuarios_gestionar, empresas_registrar, fotos_ver, resultados_consultar, informes_descargar. RF-002.';

ALTER TABLE `ROL_PERMISO` COMMENT = 'Tabla puente N:M. Rol -> muchos permisos y permiso -> muchos roles. Administrador no debe recibir fotos_ver segun RF-002.';

ALTER TABLE `EMPRESAS` COMMENT = 'Datos de la organizacion. id_usuario_registro identifica quien la creo; no representa por si solo todos los accesos permitidos.';

ALTER TABLE `CONTACTOS_EMPRESA` COMMENT = 'Sustituye persona_contacto textual: cada contacto tiene sus propios datos. Multicontacto es propuesta de diseno; RF-004 solo pide contacto opcional.';

ALTER TABLE `VINCULACIONES_EMPRESA` COMMENT = 'Tabla intermedia Usuario N:M Empresa con historial. Solo se consultan vinculaciones vigentes. IndependienteCreador exige EMPRESAS.id_usuario_registro igual al usuario.';

ALTER TABLE `PUESTOS_TRABAJO` COMMENT = 'Area y cargo son opcionales. Validar que correspondan a la empresa del salon del puesto.';

ALTER TABLE `VISITAS` COMMENT = 'Una reserva produce 0 o 1 visita. El evaluador responsable debe tener acceso a la empresa de la reserva.';

ALTER TABLE `HISTORIAL_ESTADOS` COMMENT = 'Una fila referencia exactamente UNA entidad entre usuario afectado, reserva, visita, pendiente o sugerencia. MySQL CHECK obligatorio; cubre transiciones y responsables.';

ALTER TABLE `EVALUACIONES` COMMENT = 'La postura pertenece al puesto dentro de una visita; el puesto debe pertenecer al salon de esa reserva.';

ALTER TABLE `TIPOS_CONDICION` COMMENT = 'Catalogo de seis condiciones: escritorio alto, pantalla alta, pies colgando, apoyapies, apoyabrazos, silla regulable.';

ALTER TABLE `EVALUACION_CONDICIONES` COMMENT = 'Tabla puente N:M: la respuesta depende de la evaluacion Y de la condicion.';

ALTER TABLE `FOTOGRAFIAS` COMMENT = 'En MySQL solo metadatos y ruta protegida; no guardar los bytes de la imagen.';

ALTER TABLE `ANALISIS_RULA` COMMENT = 'Cada nuevo analisis de la misma foto crea un registro diferente, sin sobrescribir resultados anteriores.';

ALTER TABLE `ANALISIS_AJUSTES` COMMENT = 'Tabla puente N:M; no almacenar nueve columnas booleanas de ajuste en ANALISIS_RULA.';

ALTER TABLE `FACTORES_RULA` COMMENT = 'Datos observados para actividad muscular y fuerza; el puntaje se calcula con las reglas RULA.';

ALTER TABLE `RESULTADOS_RULA` COMMENT = 'Instantanea historica de resultados, necesaria para ficha y comparacion. El semaforo se consulta por rango.';

ALTER TABLE `NIVELES_RIESGO` COMMENT = 'Rangos del semaforo almacenados en BD; cuatro niveles oficiales RULA se interpretan segun puntuacion final.';

ALTER TABLE `PENDIENTES_ARREGLO` COMMENT = 'Solo cerrar si nueva reevaluacion del mismo puesto da Verde/Amarillo, y conservar el pendiente anterior.';

ALTER TABLE `REGLAS_SUGERENCIA` COMMENT = 'La regla se activa segun las condiciones y/o puntuaciones que se configuran en las tablas puente. Evaluar todas las condiciones de la regla.';

ALTER TABLE `REGLA_CONDICIONES` COMMENT = 'Regla N:M Tipo de condicion, con valor esperado Si/No.';

ALTER TABLE `REGLA_SEGMENTOS` COMMENT = 'Regla N:M Segmento corporal; define un umbral sobre puntos de cada segmento.';

ALTER TABLE `USUARIO_ROL` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `USUARIO_ROL` ADD FOREIGN KEY (`id_rol`) REFERENCES `ROLES` (`id_rol`);

ALTER TABLE `ROL_PERMISO` ADD FOREIGN KEY (`id_rol`) REFERENCES `ROLES` (`id_rol`);

ALTER TABLE `ROL_PERMISO` ADD FOREIGN KEY (`id_permiso`) REFERENCES `PERMISOS` (`id_permiso`);

ALTER TABLE `USUARIOS` ADD FOREIGN KEY (`id_usuario_aprobador`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `CREDENCIALES_ACCESO` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `INTENTOS_ACCESO` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `EVALUADORES` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `EMPRESAS` ADD FOREIGN KEY (`id_usuario_registro`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `CONTACTOS_EMPRESA` ADD FOREIGN KEY (`id_empresa`) REFERENCES `EMPRESAS` (`id_empresa`);

ALTER TABLE `CONTACTOS_EMPRESA` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `VINCULACIONES_EMPRESA` ADD FOREIGN KEY (`id_usuario`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `VINCULACIONES_EMPRESA` ADD FOREIGN KEY (`id_empresa`) REFERENCES `EMPRESAS` (`id_empresa`);

ALTER TABLE `SEDES` ADD FOREIGN KEY (`id_empresa`) REFERENCES `EMPRESAS` (`id_empresa`);

ALTER TABLE `SALONES` ADD FOREIGN KEY (`id_sede`) REFERENCES `SEDES` (`id_sede`);

ALTER TABLE `AREAS` ADD FOREIGN KEY (`id_empresa`) REFERENCES `EMPRESAS` (`id_empresa`);

ALTER TABLE `CARGOS` ADD FOREIGN KEY (`id_empresa`) REFERENCES `EMPRESAS` (`id_empresa`);

ALTER TABLE `PUESTOS_TRABAJO` ADD FOREIGN KEY (`id_salon`) REFERENCES `SALONES` (`id_salon`);

ALTER TABLE `PUESTOS_TRABAJO` ADD FOREIGN KEY (`id_area`) REFERENCES `AREAS` (`id_area`);

ALTER TABLE `PUESTOS_TRABAJO` ADD FOREIGN KEY (`id_cargo`) REFERENCES `CARGOS` (`id_cargo`);

ALTER TABLE `RESERVAS` ADD FOREIGN KEY (`id_salon`) REFERENCES `SALONES` (`id_salon`);

ALTER TABLE `RESERVAS` ADD FOREIGN KEY (`id_usuario_registro`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `VISITAS` ADD FOREIGN KEY (`id_reserva`) REFERENCES `RESERVAS` (`id_reserva`);

ALTER TABLE `VISITAS` ADD FOREIGN KEY (`id_evaluador`) REFERENCES `EVALUADORES` (`id_usuario`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_usuario_actor`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_usuario_afectado`) REFERENCES `USUARIOS` (`id_usuario`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_reserva`) REFERENCES `RESERVAS` (`id_reserva`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_visita`) REFERENCES `VISITAS` (`id_visita`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_pendiente`) REFERENCES `PENDIENTES_ARREGLO` (`id_pendiente`);

ALTER TABLE `HISTORIAL_ESTADOS` ADD FOREIGN KEY (`id_sugerencia`) REFERENCES `SUGERENCIAS` (`id_sugerencia`);

ALTER TABLE `EVALUACIONES` ADD FOREIGN KEY (`id_visita`) REFERENCES `VISITAS` (`id_visita`);

ALTER TABLE `EVALUACIONES` ADD FOREIGN KEY (`id_puesto`) REFERENCES `PUESTOS_TRABAJO` (`id_puesto`);

ALTER TABLE `EVALUACIONES` ADD FOREIGN KEY (`id_evaluador`) REFERENCES `EVALUADORES` (`id_usuario`);

ALTER TABLE `EVALUACION_CONDICIONES` ADD FOREIGN KEY (`id_evaluacion`) REFERENCES `EVALUACIONES` (`id_evaluacion`);

ALTER TABLE `EVALUACION_CONDICIONES` ADD FOREIGN KEY (`id_condicion`) REFERENCES `TIPOS_CONDICION` (`id_condicion`);

ALTER TABLE `FOTOGRAFIAS` ADD FOREIGN KEY (`id_evaluacion`) REFERENCES `EVALUACIONES` (`id_evaluacion`);

ALTER TABLE `ANALISIS_RULA` ADD FOREIGN KEY (`id_fotografia`) REFERENCES `FOTOGRAFIAS` (`id_fotografia`);

ALTER TABLE `ANALISIS_RULA` ADD FOREIGN KEY (`id_evaluador`) REFERENCES `EVALUADORES` (`id_usuario`);

ALTER TABLE `MEDICIONES_CORPORALES` ADD FOREIGN KEY (`id_analisis`) REFERENCES `ANALISIS_RULA` (`id_analisis`);

ALTER TABLE `MEDICIONES_CORPORALES` ADD FOREIGN KEY (`id_segmento`) REFERENCES `SEGMENTOS_CORPORALES` (`id_segmento`);

ALTER TABLE `AJUSTES_RULA` ADD FOREIGN KEY (`id_segmento`) REFERENCES `SEGMENTOS_CORPORALES` (`id_segmento`);

ALTER TABLE `ANALISIS_AJUSTES` ADD FOREIGN KEY (`id_analisis`) REFERENCES `ANALISIS_RULA` (`id_analisis`);

ALTER TABLE `ANALISIS_AJUSTES` ADD FOREIGN KEY (`id_ajuste`) REFERENCES `AJUSTES_RULA` (`id_ajuste`);

ALTER TABLE `ANALISIS_RULA` ADD FOREIGN KEY (`id_analisis`) REFERENCES `FACTORES_RULA` (`id_analisis`);

ALTER TABLE `ANALISIS_RULA` ADD FOREIGN KEY (`id_analisis`) REFERENCES `RESULTADOS_RULA` (`id_analisis`);

ALTER TABLE `PENDIENTES_ARREGLO` ADD FOREIGN KEY (`id_analisis_origen`) REFERENCES `ANALISIS_RULA` (`id_analisis`);

ALTER TABLE `PENDIENTES_ARREGLO` ADD FOREIGN KEY (`id_analisis_cierre`) REFERENCES `ANALISIS_RULA` (`id_analisis`);

ALTER TABLE `REGLA_CONDICIONES` ADD FOREIGN KEY (`id_regla`) REFERENCES `REGLAS_SUGERENCIA` (`id_regla`);

ALTER TABLE `REGLA_CONDICIONES` ADD FOREIGN KEY (`id_condicion`) REFERENCES `TIPOS_CONDICION` (`id_condicion`);

ALTER TABLE `REGLA_SEGMENTOS` ADD FOREIGN KEY (`id_regla`) REFERENCES `REGLAS_SUGERENCIA` (`id_regla`);

ALTER TABLE `REGLA_SEGMENTOS` ADD FOREIGN KEY (`id_segmento`) REFERENCES `SEGMENTOS_CORPORALES` (`id_segmento`);

ALTER TABLE `SUGERENCIAS` ADD FOREIGN KEY (`id_analisis`) REFERENCES `ANALISIS_RULA` (`id_analisis`);

ALTER TABLE `SUGERENCIAS` ADD FOREIGN KEY (`id_regla`) REFERENCES `REGLAS_SUGERENCIA` (`id_regla`);

ALTER TABLE `SUGERENCIAS` ADD FOREIGN KEY (`id_usuario_creador`) REFERENCES `USUARIOS` (`id_usuario`);
