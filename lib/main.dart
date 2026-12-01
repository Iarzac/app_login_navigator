import 'package:flutter/material.dart';

// Credenciales válidas
const String kUsuarioValido = 'verduzco';
const String kClaveValida = 'verduzco';

// Colores de la app
const Color kFondoLogin = Color(0xFF1A237E); // Azul marino
const Color kAcento = Color(0xFFFFB300); // Ámbar
const Color kFondoValido = Color(0xFFE8F5E9); // Verde claro
const Color kFondoInvalido = Color(0xFFFFEBEE); // Rojo claro

void main() {
  runApp(const MiAppLogin());
}

// --- APP RAÍZ ---
class MiAppLogin extends StatelessWidget {
  const MiAppLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Navigator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kFondoLogin),
      ),
      home: const PaginaLogin(),
    );
  }
}

// =============================================================
// ACTIVIDAD 1: captura usuario y clave
// =============================================================
class PaginaLogin extends StatefulWidget {
  const PaginaLogin({super.key});

  @override
  State<PaginaLogin> createState() => _PaginaLoginState();
}

class _PaginaLoginState extends State<PaginaLogin> {
  final _usuarioController = TextEditingController();
  final _claveController = TextEditingController();
  final _usuarioFocusNode = FocusNode();

  @override
  void dispose() {
    _usuarioController.dispose();
    _claveController.dispose();
    _usuarioFocusNode.dispose();
    super.dispose();
  }

  // Envía los datos a la segunda actividad con Navigator
  Future<void> _ingresar() async {
    final usuario = _usuarioController.text.trim();
    final clave = _claveController.text;
    final esValido = usuario == kUsuarioValido && clave == kClaveValida;

    FocusScope.of(context).unfocus();

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaginaResultado(usuario: usuario, esValido: esValido),
      ),
    );

    // Al regresar se limpian los campos y el foco vuelve al usuario
    _usuarioController.clear();
    _claveController.clear();
    _usuarioFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kFondoLogin,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset('assets/login_icon.png', height: 130),
                const SizedBox(height: 20),
                const Text(
                  'Inicio de Sesión',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: _usuarioController,
                  focusNode: _usuarioFocusNode,
                  textInputAction: TextInputAction.next,
                  decoration: _decoracion('Usuario', Icons.person_outline),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _claveController,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _ingresar(),
                  decoration: _decoracion('Clave', Icons.lock_outline),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _ingresar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kAcento,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('INGRESAR', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _decoracion(String label, IconData icono) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icono, color: kFondoLogin),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kAcento, width: 3),
      ),
    );
  }
}

// =============================================================
// ACTIVIDAD 2: recibe los datos y avisa con un diálogo
// =============================================================
class PaginaResultado extends StatefulWidget {
  final String usuario;
  final bool esValido;

  const PaginaResultado({super.key, required this.usuario, required this.esValido});

  @override
  State<PaginaResultado> createState() => _PaginaResultadoState();
}

class _PaginaResultadoState extends State<PaginaResultado> {
  @override
  void initState() {
    super.initState();
    // Muestra el diálogo en cuanto se abre la segunda actividad
    WidgetsBinding.instance.addPostFrameCallback((_) => _mostrarDialogo());
  }

  void _mostrarDialogo() {
    final valido = widget.esValido;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          valido ? Icons.verified_user : Icons.gpp_bad,
          color: valido ? Colors.green[700] : Colors.red[700],
          size: 64,
        ),
        title: Text(valido ? 'Usuario válido' : 'Usuario no válido'),
        content: Text(
          valido
              ? 'Bienvenido, ${widget.usuario}. Tus credenciales son correctas.'
              : 'El usuario o la clave son incorrectos.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(); // Cierra el diálogo
              if (!valido) Navigator.of(context).pop(); // Regresa al login
            },
            child: Text(valido ? 'CONTINUAR' : 'INTENTAR DE NUEVO'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final valido = widget.esValido;
    final color = valido ? Colors.green[700]! : Colors.red[700]!;

    return Scaffold(
      backgroundColor: valido ? kFondoValido : kFondoInvalido,
      appBar: AppBar(
        title: Text(valido ? 'Acceso concedido' : 'Acceso denegado'),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(valido ? Icons.verified_user : Icons.gpp_bad, color: color, size: 110),
              const SizedBox(height: 20),
              Text(
                valido ? 'Bienvenido' : 'No se pudo iniciar sesión',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, color: color),
              ),
              if (valido)
                Text(
                  widget.usuario,
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: color),
                ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.logout),
                label: Text(valido ? 'Cerrar sesión' : 'Volver al login'),
                style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
