import 'package:serverpod/serverpod.dart';

// Este es el archivo que TÚ creas y editas para la lógica del backend.
// Ubicación: dateo_server/lib/src/endpoints/auth_endpoint.dart

class AuthEndpoint extends Endpoint {
  
  /// Define la función que será accesible desde tu app de Flutter.
  /// Recibe los datos del formulario de login y devuelve un mensaje (String).
  Future<String> login(Session session, String email, String password) async {
    // 'session.log' es como un print() para el servidor. Muy útil para depurar.
    session.log('Intento de login con el email: $email');

    // Lógica simple para este ejemplo.
    // En una aplicación real, aquí es donde buscarías en la base de datos.
    if (email == 'erick@test.com' && password == '1234') {
      session.log('Login exitoso para $email');
      
      // Devolvemos el mensaje de éxito. Flutter recibirá este texto.
      return '¡Bienvenido de vuelta, Erick!';
    } else {
      session.log('Falló el login para $email');
      
      // Devolvemos el mensaje de error.
      return 'Email o contraseña incorrectos. Intenta de nuevo.';
    }
  }
}
