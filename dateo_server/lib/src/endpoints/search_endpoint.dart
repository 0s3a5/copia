// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:serverpod/serverpod.dart';
// import 'package:dateo_server/generated/protocol.dart';
// class SearchEndpoint extends Endpoint {
//   // 🔑 Cambia esto por el ID de tu proyecto Firestore
//   final String _projectId = 'TU_PROYECTO_ID';

//   Future<List<SearchResult>> searchProducts(Session session, String searchTerm) async {
//     if (searchTerm.trim().isEmpty) {
//       return [];
//     }

//     final normalizedTerm = searchTerm.trim().toLowerCase();

//     try {
//       // 🔹 Construye la URL base de Firestore
//       final url =
//           'https://firestore.googleapis.com/v1/projects/$_projectId/databases/(default)/documents/Producto';

//       // 🔹 Llama a Firestore
//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode != 200) {
//         session.log(
//           'Error HTTP: ${response.statusCode}, body: ${response.body}',
//           level: LogLevel.error,
//         );
//         throw Exception('No se pudo conectar con Firestore.');
//       }

//       final data = jsonDecode(response.body);

//       if (data['documents'] == null) return [];

//       final results = <SearchResult>[];

//       // 🔹 Recorre los documentos de Firestore
//       for (var doc in data['documents']) {
//         final fields = doc['fields'] ?? {};
//         final nombre = (fields['Nombre']?['stringValue'] ?? '').toString().toLowerCase();

//         // Filtro básico: que contenga el texto buscado
//         if (nombre.contains(normalizedTerm)) {
//           results.add(SearchResult(
//             productoNombre: fields['Nombre']?['stringValue'] ?? 'Sin Nombre',
//             tiendaNombre: fields['Nombre_tienda']?['stringValue'] ?? 'Sin Tienda',
//             precio: int.tryParse(fields['Precio']?['integerValue'] ?? '0') ?? 0,
//             productoId: doc['name'] ?? '',
//           ));
//         }
//       }

//       return results;
//     } catch (e, st) {
//       session.log('Error en búsqueda Firestore: $e\n$st', level: LogLevel.error);
//       throw Exception('Error interno del servidor durante la búsqueda.');
//     }
//   }
// }
