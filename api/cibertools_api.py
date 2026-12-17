"""cibertools_api.py - API REST de Cibertools (P14, apartado 3).

CRUD completo de la tabla herramienta de PostgreSQL:
  GET    /api/herramientas           lista todas
  GET    /api/herramientas/<numero>  una
  POST   /api/herramientas           crea
  PUT    /api/herramientas/<numero>  modifica
  DELETE /api/herramientas/<numero>  borra
  GET    /api/salud                  comprueba la conexión con la base de datos
"""
import os

import psycopg
from flask import Flask, jsonify, request
from psycopg.rows import dict_row

app = Flask(__name__)

DSN = "host={h} port=5432 dbname={d} user={u} password={p}".format(
    h=os.environ.get("DB_HOST", "cibertools-db"),
    d=os.environ.get("DB_NAME", "cibertools"),
    u=os.environ.get("DB_USER", "cibertools"),
    p=os.environ["DB_PASSWORD"],
)
CAMPOS = ["numero", "simbolo", "nombre", "familia", "grupo", "periodo",
          "descripcion", "url", "licencia"]
OBLIGATORIOS = ["numero", "simbolo", "nombre", "familia", "grupo", "periodo"]


def conectar():
    return psycopg.connect(DSN, row_factory=dict_row)


def datos_validos(d):
    faltan = [c for c in OBLIGATORIOS if d.get(c) in (None, "")]
    if faltan:
        return "Faltan campos: " + ", ".join(faltan)
    try:
        for c in ("numero", "grupo", "periodo"):
            d[c] = int(d[c])
    except (TypeError, ValueError):
        return "numero, grupo y periodo deben ser números"
    return None


def error_bd(e):
    # Errores de las restricciones de la tabla (UNIQUE, CHECK) -> 409 con un mensaje claro
    if isinstance(e, psycopg.errors.UniqueViolation):
        return jsonify(error="Ya existe una herramienta con ese número, símbolo o casilla"), 409
    if isinstance(e, psycopg.errors.CheckViolation):
        return jsonify(error="Familia, grupo (1-18) o periodo (1-7) no válidos"), 409
    return jsonify(error=str(e)), 500


@app.get("/api/salud")
def salud():
    with conectar() as c:
        total = c.execute("SELECT count(*) AS n FROM herramienta").fetchone()["n"]
    return jsonify(estado="ok", herramientas=total)


@app.get("/api/herramientas")
def listar():
    with conectar() as c:
        filas = c.execute("SELECT * FROM herramienta ORDER BY numero").fetchall()
    return jsonify(filas)


@app.get("/api/herramientas/<int:numero>")
def ver(numero):
    with conectar() as c:
        fila = c.execute("SELECT * FROM herramienta WHERE numero = %s", (numero,)).fetchone()
    return (jsonify(fila), 200) if fila else (jsonify(error="No existe"), 404)


@app.post("/api/herramientas")
def crear():
    d = {c: (request.get_json(silent=True) or {}).get(c) for c in CAMPOS}
    err = datos_validos(d)
    if err:
        return jsonify(error=err), 400
    try:
        with conectar() as c:
            fila = c.execute(
                "INSERT INTO herramienta (" + ", ".join(CAMPOS) + ") VALUES ("
                + ", ".join(["%s"] * len(CAMPOS)) + ") RETURNING *",
                [d[k] for k in CAMPOS]).fetchone()
    except psycopg.Error as e:
        return error_bd(e)
    return jsonify(fila), 201


@app.put("/api/herramientas/<int:numero>")
def modificar(numero):
    d = {c: (request.get_json(silent=True) or {}).get(c) for c in CAMPOS}
    d["numero"] = d["numero"] if d["numero"] not in (None, "") else numero
    err = datos_validos(d)
    if err:
        return jsonify(error=err), 400
    try:
        with conectar() as c:
            fila = c.execute(
                "UPDATE herramienta SET " + ", ".join(k + " = %s" for k in CAMPOS)
                + " WHERE numero = %s RETURNING *",
                [d[k] for k in CAMPOS] + [numero]).fetchone()
    except psycopg.Error as e:
        return error_bd(e)
    return (jsonify(fila), 200) if fila else (jsonify(error="No existe"), 404)


@app.delete("/api/herramientas/<int:numero>")
def borrar(numero):
    with conectar() as c:
        fila = c.execute("DELETE FROM herramienta WHERE numero = %s RETURNING numero",
                         (numero,)).fetchone()
    return ("", 204) if fila else (jsonify(error="No existe"), 404)
