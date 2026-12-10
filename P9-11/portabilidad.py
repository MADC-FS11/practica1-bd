from pathlib import Path
import json, sqlite3, subprocess

base = Path(__file__).resolve().parent
tablas = ("usuario", "cliente", "cuenta_cliente", "cuenta_personal", "pedido",
          "producto", "detalle_pedido", "inventario", "movimiento_inventario")
elegidas = (1, 2, 5, 10, 11)
def pg(sql):
    cmd = ["docker", "compose", "-p", "practica911", "-f", "P6-8/compose.yaml",
           "exec", "-T", "malu", "psql", "-X", "-At", "-v", "ON_ERROR_STOP=1",
           "-U", "practica", "-d", "malu_p911", "-c", sql]
    return [json.loads(line) for line in subprocess.check_output(
        cmd, cwd=base.parent, encoding="utf-8").splitlines() if line.strip()]

with sqlite3.connect(":memory:") as db:
    db.executescript((base / "esquema-sqlite.sql").read_text(encoding="utf-8"))
    for t in tablas:
        filas = pg(f"SELECT row_to_json(t) FROM (SELECT * FROM {t}) t")
        if filas:
            nombres = ",".join(f'"{x}"' for x in filas[0])
            marcas = ",".join("?" for _ in filas[0])
            db.executemany(f"INSERT INTO {t}({nombres}) VALUES ({marcas})",
                           [tuple(x.values()) for x in filas])
    assert not db.execute("PRAGMA foreign_key_check").fetchall()
    for n in elegidas:
        script = (base / "consultas" / f"{n:02}.sql").read_text(encoding="utf-8").strip().rstrip(";")
        real = pg(f"SELECT row_to_json(t) FROM ({script}\n) t")
        copia = db.execute(script).fetchall()
        normal = lambda rows: sorted(map(repr, rows))
        assert normal([tuple(r.values()) for r in real]) == normal(copia), (n, real, copia)
        print(f"Consulta {n:02}: PostgreSQL y SQLite coinciden ({len(copia)} filas)")
        for row in copia:
            print(row)
