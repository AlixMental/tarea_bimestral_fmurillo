class Contacto {
  int? id;
  String nombre;
  String telefono;
  String email;
  String empresa;

  Contacto({
    this.id,
    required this.nombre,
    required this.telefono,
    required this.email,
    required this.empresa,
  });

  // conversion de los datos para guardar en SQlite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'telefono': telefono,
      'email': email,
      'empresa': empresa,
    };
  }

  // conversion de datos de Squlite
  factory Contacto.fromMap(Map<String, dynamic> map) {
    return Contacto(
      id: map['id'],
      nombre: map['nombre'],
      telefono: map['telefono'],
      email: map['email'],
      empresa: map['empresa'],
    );
  }
}
