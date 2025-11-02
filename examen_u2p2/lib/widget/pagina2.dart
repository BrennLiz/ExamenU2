import 'package:examen_u2p2/widget/pagina3.dart';
import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget{
  final String nombre;
  const Pagina2({super.key,
      required this.nombre,
  });
  @override
  State<StatefulWidget> createState() {
    return Clase2();
  }
}
class Clase2 extends State<Pagina2>{
  final _llave = GlobalKey<FormState>();
  final TextEditingController edad = TextEditingController();
  final TextEditingController telefono = TextEditingController();
  
 late String cad;
@override
  void initState() {
    super.initState();
    cad = "Nombre: ${widget.nombre}";
  }


  String? _ValidarEdad(String? value){
      if (value == null || value.isEmpty){
        return 'Escribe una edad';
      }
      if (!(value.length <= 3)){ //solo se aceptan 3 numeros como maximo (9>7)
        return 'La edad debe ser 3 digitos';
      }
       final exp = RegExp(r'^[0-9]*$');
      if(!exp.hasMatch(value)){
        return 'Ingresa solo numeros';
      }
      return null;
  }
   String? _validarTelefono(String? value){
      if (value == null || value.isEmpty){
        return 'Escribe un Telefono';
      }
      if (!(value.length == 10)){
        return 'El telefono debe ser 10 digitos';
      }
       final exp = RegExp(r'^[0-9]*$');
      if(!exp.hasMatch(value)){
        return 'Ingresa solo numeros';
      }
      return null;
  }


 void Validar(){
  if (_llave.currentState?.validate() ?? false){
     int e = int.tryParse(edad.text) ?? 0;
     int t = int.tryParse(telefono.text) ?? 0;
     
     Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => Pagina3(
              nombre: widget.nombre,
              edad: e,
              telefono: t,
            ),
            ),
          );
  }else{
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Datos incorrectos')),
      );
    }
 }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina 2'),
        backgroundColor: const Color.fromARGB(255, 243, 33, 156),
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
                      controller: edad,
                       decoration: const InputDecoration(
                      labelText: 'Edad',
                      border: OutlineInputBorder(),
                    ),
                    validator: _ValidarEdad,
                    ),
                    TextFormField(
                      controller: telefono,
                       decoration: const InputDecoration(
                      labelText: 'Telefono',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validarTelefono,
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

}

