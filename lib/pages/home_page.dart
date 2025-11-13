import 'package:flutter/material.dart';
import '../services/firebase_service.dart'; // Importa el servicio

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Usuarios')),
      body: FutureBuilder(
        future: getUsuarios(),
        builder: ((context, snapshot) {
          if (snapshot.hasData == false) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: snapshot.data?.length,
              itemBuilder: ((context, index) {
                final nombreUsuario =
                    snapshot.data?[index]['nombre'] ?? 'Sin nombre';
                final emailUsuario =
                    snapshot.data?[index]['email'] ?? 'Sin email';
                final noCuentaUsuario =
                    snapshot.data?[index]['nocuenta'] ?? 'Sin No. Cuenta';

                final inicial = nombreUsuario.isNotEmpty
                    ? nombreUsuario.substring(0, 1)
                    : '?';

                return Dismissible(
                  key: Key(snapshot.data?[index]['uid']),
                  background: Container(
                    color: const Color.fromARGB(255, 131, 9, 131),
                    child: const Icon(Icons.delete),
                  ),
                  direction: DismissDirection.startToEnd,
                  confirmDismiss: (direction) async {
                    bool result = false;

                    result = await showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Confirmación'),
                          content: Text(
                            '¿Estás seguro de querer eliminar a ${snapshot.data?[index]['nombre']}?',
                          ),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context, true);
                              },
                              child: const Text('Sí'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context, false);
                              },
                              child: const Text(
                                'Cancelar',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        );
                      },
                    );

                    return result;
                  },
                  onDismissed: (direction) async {
                    await deleteUsuario(snapshot.data?[index]['uid']);
                    snapshot.data?.removeAt(index);
                  },
                  child: ListTile(
                    title: Text(nombreUsuario),
                    subtitle: Text("$emailUsuario - $noCuentaUsuario"),
                    leading: CircleAvatar(child: Text(inicial)),
                    onTap: () async {
                      await Navigator.pushNamed(
                        context,
                        '/edit',
                        arguments: {
                          'uid': snapshot.data?[index]['uid'],
                          'nombre': snapshot.data?[index]['nombre'],
                          'eMail': snapshot.data?[index]['email'],
                          'nCuenta': snapshot.data?[index]['nocuenta'],
                        },
                      );
                      setState(() {});
                    },
                  ),
                );
              }),
            );
          }
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
