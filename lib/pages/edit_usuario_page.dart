// --- ESTA ES LA LÍNEA CORREGIDA ---
// Usa una ruta relativa (..) para subir un nivel y encontrar 'services'
import '../services/firebase_service.dart';
import 'package:flutter/material.dart';

// 1. El nombre de la clase se cambió a EditUsuario
class EditUsuario extends StatefulWidget {
  const EditUsuario({super.key});

  @override
  State<EditUsuario> createState() => _EditUsuarioState();
}

class _EditUsuarioState extends State<EditUsuario> {
  TextEditingController nombreController = TextEditingController(text: '');
  TextEditingController emailController = TextEditingController(text: '');
  TextEditingController nocuentaController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    // --- ESTE ES EL PASO 5 (Recibir argumentos) ---
    final Map arguments = ModalRoute.of(context)!.settings.arguments as Map;
    nombreController.text = arguments['nombre'];
    emailController.text = arguments['eMail'];
    nocuentaController.text = arguments['nCuenta'];
    // ------------------------------------

    return Scaffold(
      appBar: AppBar(
        // 2. El título se cambió
        title: const Text('Editar usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: <Widget>[
            const SizedBox(height: 10),
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nombre',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nocuentaController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'No. cuenta',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // --- ESTE ES EL PASO 8 APLICADO ---
              onPressed: () async {
                await editUsuario(
                  arguments['uid'],
                  nombreController.text,
                  emailController.text,
                  nocuentaController.text,
                ).then((_) {
                  Navigator.pop(context);
                });
              },
              // 3. El botón se cambió
              child: const Text('Actualizar'),
            ),
          ],
        ),
      ),
    );
  }
}
