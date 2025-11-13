// PASO 2: Esta es la línea de "importación" que te pidió tu maestro.
// Funciona porque ya "instalaste" el paquete en el Paso A.
import 'package:cloud_firestore/cloud_firestore.dart';

//Creamos la variable db, de tipo FirebaseFirestore
FirebaseFirestore db = FirebaseFirestore.instance;

//Creamos un Future, que nos traerá los registros (Documentos), almacenados en firebase (Firestore Database)
Future<List> getUsuarios() async {
  //Creamos la variable usuarios de tipo List, para recibir los registros
  List usuarios = [];
  //Creamos una variable de tipo CollectionReference, de nombre collectionReferenceUsuarios que apunta a la
  //collection “usuarios”
  CollectionReference collectionReferenceUsuarios = db.collection('usuarios');

  QuerySnapshot queryUsuarios = await collectionReferenceUsuarios.get();

  // --- CORRECCIÓN IMPORTANTE ---
  // Tu 'onTap' necesita el 'uid'. El código original no lo estaba obteniendo.
  // Este código modificado se asegura de añadir el ID del documento a la lista.
  queryUsuarios.docs.forEach((documento) {
    // Se convierte el documento a un mapa
    Map<String, dynamic> data = documento.data() as Map<String, dynamic>;
    // Se obtiene el ID (uid) del documento
    final String uid = documento.id;
    // Se añade el uid al mapa de datos
    data['uid'] = uid;
    // Se añade el mapa completo a la lista
    usuarios.add(data);
  });
  // --- FIN DE LA CORRECCIÓN ---

  return usuarios;
}

// --- PASO 5 APLICADO ---
// Esta es la función para guardar el usuario, como la pediste
Future<void> agregarUsuario(
  String nNombre,
  String nEmail,
  String nCuenta,
) async {
  //CollectionReference collectionReferenceUsuarios = db.collection('usuarios');

  // Se corrigieron los '&#39;' por comillas simples
  await db.collection('usuarios').add({
    'nombre': nNombre,
    'email': nEmail,
    'nocuenta': nCuenta,
  });
}

// --- PASO 6 APLICADO ---
Future<void> editUsuario(
  String uid,
  String eNombre,
  String eMail,
  String eCuenta,
) async {
  // 1. Se corrigió 'personas' por 'usuarios' para que coincida con tu colección
  // 2. Se corrigieron los errores de sintaxis (&quot; y &#39;)
  await db.collection('usuarios').doc(uid).set({
    "nombre": eNombre,
    "email": eMail,
    "nocuenta": eCuenta,
  });
}

// --- PASO 7 APLICADO ---
// Se añade la función 'deleteUsuario'
Future<void> deleteUsuario(String uid) async {
  // Se corrigieron los '&#39;'
  await db.collection('usuarios').doc(uid).delete();
}
