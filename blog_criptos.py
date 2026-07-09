from flask import Flask, jsonify, request, render_template
from database import get_connection

app = Flask(__name__)

print("Conexión lista para la base de datos del blog")


@app.route('/', methods=['GET'])
def index():
    return render_template('index.html')

# ========================================================
# ENDPOINTS DE  (json))
# ========================================================

@app.route('/articulos', methods=['GET'])
def obtener_articulos():
    conexion = get_connection()
    cursor = conexion.cursor()

    cursor.execute("SELECT id, titulo, contenido, activo_id FROM articulos")
    datos = cursor.fetchall()
    articulos = []

    for articulo in datos:
        articulos.append({
            "id": articulo[0],
            "titulo": articulo[1],
            "contenido": articulo[2],
            "activo_id": articulo[3]
        })

    cursor.close()
    conexion.close()
    return jsonify(articulos)


@app.route('/articulos/<int:id>', methods=['GET'])
def obtener_articulo(id):
    conexion = get_connection()
    cursor = conexion.cursor()

    cursor.execute("SELECT id, titulo, contenido, activo_id FROM articulos WHERE id=%s", (id,))
    articulo = cursor.fetchone()
    cursor.close()
    conexion.close()

    if articulo:
        return jsonify({
            "id": articulo[0],
            "titulo": articulo[1],
            "contenido": articulo[2],
            "activo_id": articulo[3]
        })

    return jsonify({"error": "Artículo no encontrado"}), 404


@app.route('/articulos', methods=['POST'])
def crear_articulo():
    datos = request.get_json()
    conexion = get_connection()
    cursor = conexion.cursor()

    cursor.execute(
        'INSERT INTO articulos(titulo, contenido, activo_id) VALUES(%s, %s, %s) RETURNING id',
        (datos['titulo'], datos['contenido'], datos['activo_id'])
    )

    nuevo_id = cursor.fetchone()[0]
    conexion.commit()
    cursor.close()
    conexion.close()

    return jsonify({
        'id': nuevo_id,
        'titulo': datos['titulo'],
        'contenido': datos['contenido'],
        'activo_id': datos['activo_id']
    }), 201


@app.route('/articulos/<int:id>', methods=['PUT'])
def actualizar_articulo(id):
    datos = request.get_json()
    conexion = get_connection()
    cursor = conexion.cursor()

    cursor.execute(
        'UPDATE articulos SET titulo=%s, contenido=%s, activo_id=%s WHERE id=%s',
        (datos['titulo'], datos['contenido'], datos['activo_id'], id)
    )

    conexion.commit()
    cursor.close()
    conexion.close()

    return jsonify({'mensaje': 'Artículo actualizado correctamente'})


@app.route('/articulos/<int:id>', methods=['DELETE'])
def eliminar_articulo(id):
    conexion = get_connection()
    cursor = conexion.cursor()

    cursor.execute('DELETE FROM articulos WHERE id=%s', (id,))

    conexion.commit()
    cursor.close()
    conexion.close()

    return jsonify({'mensaje': 'Artículo eliminado correctamente'})

if __name__ == '__main__':
    app.run(debug=True)