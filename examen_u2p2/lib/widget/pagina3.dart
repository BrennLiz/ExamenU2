/*import 'package:examen_u2p2/widget/paginafinal.dart';
import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget{
  final String nombre;
  final int edad;
  final int telefono;
  const Pagina3({super.key,
      required this.nombre,
      required this.edad,
      required this.telefono,
  });
  @override
  State<StatefulWidget> createState() {
    return Clase2();
  }
}
class Clase2 extends State<Pagina3>{
  final _llave = GlobalKey<FormState>();
  final TextEditingController correo = TextEditingController();
  final TextEditingController sexo = TextEditingController();
  
 late String cad;
@override
  void initState() {
    super.initState();
    cad = "Nombre: ${widget.nombre}";
  }


  String? _validarSexo(String? value){
      if (value == null || value.isEmpty){
        return 'Escribe un nombre';
      }
      final exp = RegExp(r'^[a-z- ]*$');
      if(!exp.hasMatch(value)){
        return 'Ingresa solo minusculas';
      }
      return null;
  }

  String? _validarCorreo(String? value){
      if (value == null || value.isEmpty){
        return 'Escribe un correo';
      }
      final exp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if(!exp.hasMatch(value)){
        return 'Ingresa el correo correctamente';
      }
      return null;
  }
  


 void Validar(){
  if (_llave.currentState?.validate() ?? false){
     String c = correo.text;
     String s = sexo.text;
     Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => Paginafinal(
              nombre: n + " "+ p+" " + m,
            ),
            ),
          );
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
        title: Text('Pagina 3'),
        backgroundColor: const Color.fromARGB(255, 219, 24, 236),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Text(cad,
              style: TextStyle(
                fontSize: 24,
              ),
              ),
              ),
              Expanded(
              flex: 5,
              child: Form(
                key: _llave,
                child: Column(
                  children: [
                    TextFormField(
                      controller: sexo,
                       decoration: const InputDecoration(
                      labelText: 'Sexo',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarSexo,
                    ),
                    TextFormField(
                      controller: correo,
                       decoration: const InputDecoration(
                      labelText: 'Correo',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarCorreo,
                    ),
                  ],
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
          ],
        ),
      ),
    );
  }

}*/

import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget {
  final String nombre;
  final int edad;
  final int telefono;

  const Pagina3({
    super.key,
    required this.nombre,
    required this.edad,
    required this.telefono,
  });

  @override
  State<StatefulWidget> createState() => Clase3();
}

class Clase3 extends State<Pagina3> {
  final _llave = GlobalKey<FormState>();
  final TextEditingController correo = TextEditingController();
  final TextEditingController sexo = TextEditingController();

  late String cad;
 

  @override
  void initState() {
    super.initState();
    //cad = "Nombre: ${widget.nombre}, Edad: ${widget.edad}, Teléfono: ${widget.telefono}"; //en una sola linea
    cad = "Nombre: ${widget.nombre}\nEdad: ${widget.edad}\nTeléfono: ${widget.telefono}"; //saltos de linea
  }

  // Validaciones
  String? _validarSexo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un sexo';
    }
    final exp = RegExp(r'^[a-z- ]*$');
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo letras minúsculas';
    }
    return null;
  }

  String? _validarCorreo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un correo';
    }
    final exp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!exp.hasMatch(value)) {
      return 'Ingresa el correo correctamente';
    }
    return null;
  }

  // Mostrar el showDialog con todos los datos
  void Validar() {
    if (_llave.currentState?.validate() ?? false) {
      String c = correo.text;
      String s = sexo.text;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text(
            'Datos Completos',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nombre: ${widget.nombre}'),
              Text('Edad: ${widget.edad}'),
              Text('Teléfono: ${widget.telefono}'),
              Text('Sexo: $s'),
              Text('Correo: $c'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos incorrectos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página 3'),
        backgroundColor: const Color.fromARGB(255, 219, 24, 236),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Text(
                cad,
                style: const TextStyle(fontSize: 24),
              ),
            ),
            Expanded(
              flex: 5,
              child: Form(
                key: _llave,
                child: Column(
                  children: [
                    TextFormField(
                      controller: sexo,
                      decoration: const InputDecoration(
                        labelText: 'Sexo',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarSexo,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: correo,
                      decoration: const InputDecoration(
                        labelText: 'Correo',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarCorreo,
                    ),
                  ],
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
                  child: const Text('Aceptar'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}