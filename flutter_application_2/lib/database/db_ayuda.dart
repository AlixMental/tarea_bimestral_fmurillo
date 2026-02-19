import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/contacto.dart';

class BaseDatosAyuda {
  static final BaseDatosAyuda instancia = BaseDatosAyuda._init();
  static Database? _basedatos;

  BaseDatosAyuda._init();

  Future<Database> get database async {
    if (_basedatos != null) return _basedatos!;
    _basedatos = await _initDB('agenda_escolar.db');
    return _basedatos!;
  }

  Future<Database> _initDB(String ruta) async {
    final rutaBD = await getDatabasesPath();
    final path = join(rutaBD, ruta);
    return await openDatabase(path, version: 1, onCreate: _crearBD);
  }

  Future _crearBD(Database db, int version) async {
    // Nombre de tabla: contactos
    await db.execute('''
    CREATE TABLE contactos (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT,
      telefono TEXT,
      email TEXT,
      empresa TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE usuarios (
      usuario TEXT PRIMARY KEY,
      clave TEXT
    )
    ''');

    await db.rawInsert('INSERT INTO usuarios(usuario, clave) VALUES("Daniel", "1234")');
  }

  Future<int> crearContacto(Contacto contacto) async {
    final db = await instancia.database;
    return await db.insert('contactos', contacto.toMap());
  }

  Future<List<Contacto>> leerContactos() async {
    final db = await instancia.database;
    final res = await db.query('contactos');
    return res.map((json) => Contacto.fromMap(json)).toList();
  }

  Future<List<Contacto>> buscarContactos(String texto) async {
    final db = await instancia.database;
    final res = await db.query(
      'contactos',
      where: 'nombre LIKE ?',
      whereArgs: ['%$texto%'],
    );
    return res.map((json) => Contacto.fromMap(json)).toList();
  }

  Future<int> actualizarContacto(Contacto contacto) async {
    final db = await instancia.database;
    return await db.update(
      'contactos',
      contacto.toMap(),
      where: 'id = ?',
      whereArgs: [contacto.id],
    );
  }

  Future<int> borrarContacto(int id) async {
    final db = await instancia.database;
    return await db.delete('contactos', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> entrar(String user, String pass) async {
    final db = await instancia.database;
    final res = await db.query(
      'usuarios',
      where: 'usuario = ? AND clave = ?',
      whereArgs: [user, pass],
    );
    return res.isNotEmpty;
  }
}