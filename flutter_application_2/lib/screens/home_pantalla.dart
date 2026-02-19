import 'package:flutter/material.dart';
import '../database/db_ayuda.dart';
import '../models/contacto.dart';
import 'form_pantalla.dart'; 

class HomePantalla extends StatefulWidget {
  const HomePantalla({super.key});

  @override
  State<HomePantalla> createState() => _HomePantallaState();
}

class _HomePantallaState extends State<HomePantalla> {
  // Lista donde guardamos los contactos obtenidos de la bd
  List<Contacto> _contactos = [];
  bool _cargando = true;

  // Se cargan los contactos a la tabla contactos
  void _obtenerContactos() async {
    final datos = await BaseDatosAyuda.instancia.leerContactos();
    setState(() {
      _contactos = datos;
      _cargando = false;
    });
  }

  // Se activa solo al escribir en el buscador
  void _filtrarContactos(String texto) async {
    final datos = await BaseDatosAyuda.instancia.buscarContactos(texto);
    setState(() {
      _contactos = datos;
    });
  }

  @override
  void initState() {
    super.initState();
    _obtenerContactos(); // Parte inicial
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Contactos')),
      body: Column(
        children: [
          // Este es el buscador
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar por nombre...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: _filtrarContactos, // se filtra mientras se escribe
            ),
          ),
          
          // esta parte es la lista
          Expanded(
            child: _cargando
                ? const Center(child: CircularProgressIndicator())
                : _contactos.isEmpty
                    ? const Center(child: Text('Agenda vacía'))
                    : ListView.builder(
                        itemCount: _contactos.length,
                        itemBuilder: (context, index) {
                          final item = _contactos[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(item.nombre[0].toUpperCase()),
                              ),
                              title: Text(item.nombre),
                              subtitle: Text('${item.telefono}\n${item.empresa}'),
                              isThreeLine: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // el boton de borrar
                                  IconButton(
                                    icon: const Icon(Icons.edit, color: Colors.blue),
                                    onPressed: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => FormPantalla(contacto: item),
                                        ),
                                      );
                                      _obtenerContactos(); // Refrescar al volver
                                    },
                                  ),
                                  // Botón Eliminar
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () async {
                                      await BaseDatosAyuda.instancia.borrarContacto(item.id!);
                                      _obtenerContactos(); // Refrescar lista
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      
      // --- BOTÓN AGREGAR ---
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormPantalla()),
          );
          _obtenerContactos();
        },
      ),
    );
  }
}