import 'package:examen_u2p2/widget/pagina2.dart';
import 'package:flutter/material.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PaginaState();
  }
}


class _PaginaState extends State<Pagina1> {
 final _llave = GlobalKey<FormState>();
  final TextEditingController nombre = TextEditingController();
  final TextEditingController paterno = TextEditingController();
  final TextEditingController materno = TextEditingController();

String? _validarNombre(String? value){
      if (value == null || value.isEmpty){
        return 'Escribe un nombre';
      }
      final exp = RegExp(r'^[a-z- ]*$');
      if(!exp.hasMatch(value)){
        return 'Ingresa solo minusculas';
      }
      return null;
  }


void Validar(){
  if (_llave.currentState?.validate() ?? false){
    String n = nombre.text;
    String p = paterno.text;
    String m = materno.text;
    Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => Pagina2(
              nombre: n + " "+ p+" " + m,
            ),
            ),
          );
          print(n);
      } else {
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Datos incorrectos')),
      );
    }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Examen'),
        backgroundColor: const Color.fromARGB(255, 188, 0, 97),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- CÓDIGO MODIFICADO PARA USAR IMAGEN LOCAL (Image.asset) ---
              /*Padding(
                padding: const EdgeInsets.only(bottom: 25.0),
                child: Image.asset(
                  // *** IMPORTANTE: CAMBIA 'assets/mi_logo.png' POR LA RUTA REAL DE TU IMAGEN ***
                  'assets/img1.jpg',
                  height: 150, // Altura fija para el logo
                  fit: BoxFit.contain, // Usar 'contain' para asegurar que la imagen completa se vea
                  // Si deseas un fallback, Image.asset no tiene errorBuilder tan directo, 
                  // pero si la ruta es correcta, debería cargar.
                ),
              ),*/
              // --- FIN DEL CÓDIGO MODIFICADO ---
              Expanded(
              flex: 5,
              child: Form(
                key: _llave,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nombre,
                       decoration: const InputDecoration(
                      labelText: 'Nombre',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarNombre,
                    ),
                    TextFormField(
                      controller: paterno,
                       decoration: const InputDecoration(
                      labelText: 'Apellido paterno',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarNombre,
                    ),
                    TextFormField(
                      controller: materno,
                       decoration: const InputDecoration(
                      labelText: 'Apellido materno',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarNombre,
                    ),
                    
                  ]
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              child: SizedBox(
                height: 100,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: Validar, 
                  child: Text('Aceptar'),
                  ),
              ),
            ),
          ]
        ),
      ),
    );
  }
}