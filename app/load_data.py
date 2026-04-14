import sqlite3
import pandas as pd

#conexión
conn=sqlite3.connect("menthal_health.db")
cursor=conn.cursor()

#Leer CSV
df=pd.read_csv("data/mental_health_dataset.csv")

#insertar en raw_data
df.to_sql("raw_data", conn, if_exists="append", index=False)

#Insertar en usuarios
cursor.execute("""
INSERT INTO usuarios (id, edad, genero)
SELECT id, age, gender 
FROM raw_data
               """)

#trabajo
cursor.execute("""
INSERT INTO trabajo (usuario_id, estado_empleo, entorno_trabajo)
SELECT id, employement_status, work_environment
FROM raw_data
""")

# salud mental
cursor.execute("""
INSERT INTO salud_mental (
    usuario_id, historial, tratamiento, estres, depresion, ansiedad, riesgo
)
SELECT 
    id,
    mental_health_history,
    seeks_treatment,
    stress_level,
    depression_score,
    anxiety_score,
    mental_health_risk
FROM raw_data
""")

# hábitos
cursor.execute("""
INSERT INTO habitos (
    usuario_id, horas_sueno, actividad_fisica, soporte_social
)
SELECT 
    id,
    sleep_hours,
    physical_activity_days,
    social_support_score
FROM raw_data
""")

# rendimiento
cursor.execute("""
INSERT INTO rendimiento (usuario_id, productividad)
SELECT id, productivity_score
FROM raw_data
""")

#Guardar cambios
conn.commit()
conn.close()

print("Datos cargados correctamente")
