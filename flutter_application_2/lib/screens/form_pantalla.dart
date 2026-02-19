import 'package:flutter/material.dart';
import '../database/db_ayuda.dart';
import '../models/contacto.dart'; 

class FormPantalla extends StatefulWidget {
  final Contacto? contacto; 

  const FormPantalla({super.key, this.contacto});

  @override
  State<FormPantalla> createState() => _FormPantallaState();
}

class _FormPantallaState extends State<FormPantalla> {
  final _formKey = GlobalKey<FormState>();
  
  final _nomController = TextEditingController();
  final _telController = TextEditingController();
  final _emaController = TextEditingController();
  final _empController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.contacto != null) {
      _nomController.text = widget.contacto!.nombre;
      _telController.text = widget.contacto!.telefono;
      _emaController.text = widget.contacto!.email;
      _empController.text = widget.contacto!.empresa;
    }
  }

  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      
      final nuevoContacto = Contacto(
        id: widget.contacto?.id, 
        nombre: _nomController.text,
        telefono: _telController.text,
        email: _emaController.text,
        empresa: _empController.text,
      );

      if (widget.contacto == null) {
        await BaseDatosAyuda.instancia.crearContacto(nuevoContacto);
      } else {
        await BaseDatosAyuda.instancia.actualizarContacto(nuevoContacto);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contacto == null ? 'Nuevo Contacto' : 'Editar Contacto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(labelText: 'Nombres y Apellidos'),
                validator: (val) => val!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _telController,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                keyboardType: TextInputType.phone,
                validator: (val) => val!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _emaController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                controller: _empController,
                decoration: const InputDecoration(labelText: 'Empresa / Institución'),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _guardar,
                icon: const Icon(Icons.save),
                label: const Text('GUARDAR'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}