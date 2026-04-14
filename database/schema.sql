--Tabla RAW
CREATE TABLE raw_data(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    age INTEGER,
    gender TEXT,
    employment_status TEXT,
    menthal_health_history TEXT,
    seeks_treatment TEXT,
    stress_level INTEGER,
    sleep_hours REAL,
    physical_activity_days INTEGER,
    depression_score REAL,
    anxiety_score REAL,
    social_support_score REAL,
    productivity_score REAL,
    menthal_health_risk TEXT
);

-- TABLAS NORMALIZADAS
CREATE TABLE usuarios(
    id INTEGER PRIMARY KEY,
    edad INTEGER,
    genero TEXT
);

CREATE TABLE trabajo(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    estado_empleado TEXT,
    entorno_trabajo TEXT
);

CREATE TABLE salud_mental(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    historial TEXT,
    tratamiento TEXT,
    estres INTEGER,
    depresion REAL, 
    ansiedad REAL,
    riesgo TEXT
);

CREATE TABLE habitos(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    horas_sueno REAL,
    actividad_fisica_dias INTEGER,
    soporte_social REAL
);

CREATE TABLE rendimiento(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    productividad REAL
);