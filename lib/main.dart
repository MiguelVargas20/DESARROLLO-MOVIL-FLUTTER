import 'package:flutter/material.dart';
import 'about_screen.dart';   

// ────────────────────────────────────────────────────────────────
// Punto de entrada de la aplicación
void main() {
  runApp(const MyApp());
}

// ──────────────────────────────────────────────────────────────── 
class MyApp extends StatelessWidget {
  const MyApp({super.key});


// ── build: configuración global de la app ───────────────────────
  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Móvil',

      // Elimina la etiqueta "debug" en la esquina superior derecha
      debugShowCheckedModeBanner: false,

      // Tema visual: colores, tipografía, etc.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CalculadoraScreen(),
    );
  }
}

// ────────────────────────────────────────────────────────────────
// StatefulWidget: la pantalla cambia al mostrar resultados
// ────────────────────────────────────────────────────────────────
class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

// ── createState: crea el estado mutable de la pantalla ─────────
  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

// ────────────────────────────────────────────────────────────────
// Estado mutable de la pantalla de la calculadora
class _CalculadoraScreenState extends State<CalculadoraScreen> {

  // ── Variables de estado ───────────────────────────────────────
  String _display     = '0';    // Número visible en pantalla
  double _numero1     = 0;      // Primer operando
  double _numero2     = 0;      // Segundo operando
  String _operador    = '';     // Operador activo: +, -, *, /
  bool   _nuevoNumero = true;   // Indica si el próximo dígito inicia número nuevo

  // ── Lógica (Fase 3) ──────────────────────────  ────────────────
// ── Lógica de la calculadora ─────────────────────────────────

  // Se llama al presionar un número (0–9) o punto decimal
  void _presionarNumero(String numero) {
    setState(() {

      // Si es un nuevo número, reemplaza el display; si no, concatena
      if (_nuevoNumero) {
        _display = numero;
        _nuevoNumero = false;
      } 
      
      // Evitar múltiples puntos decimales
      else {
        if (_display == '0' && numero != '.') {
          _display = numero;
        } else {
          _display = _display + numero;
        }
      }
    });
  }

  // Se llama al presionar un operador (+, -, *, /)
  void _presionarOperador(String op) {
    setState(() {
      _numero1    = double.parse(_display);
      _operador   = op;
      _nuevoNumero = true;
    });
  }

  // Se llama al presionar "="
  void _calcularResultado() {
    setState(() {
      _numero2 = double.parse(_display);
      double resultado = 0;

// Realiza la operación según el operador activo
      switch (_operador) {
        case '+': resultado = _numero1 + _numero2; break;
        case '-': resultado = _numero1 - _numero2; break;
        case '*': resultado = _numero1 * _numero2; break;
        case '/':

        // Manejo de división por cero
          if (_numero2 != 0) {
            resultado = _numero1 / _numero2;
          } 
          // Si se intenta dividir por cero, mostrar mensaje de error
          else {
            _display     = 'Error';
            _operador    = '';
            _nuevoNumero = true;
            return; // salir sin continuar
          }
          break;
      }

      // Mostrar entero si no hay decimales significativos (6.0 → "6")
      if (resultado % 1 == 0) {
        _display = resultado.toInt().toString();
      }
      
      // De lo contrario, mostrar con hasta 6 decimales, eliminando ceros innecesarios
      else {
        _display = resultado.toStringAsFixed(6)
            .replaceAll(RegExp(r'0+$'), '')
            .replaceAll(RegExp(r'\.$'), '');
      }

//  Después de calcular, se prepara para un nuevo número o una nueva operación
      _operador    = '';
      _nuevoNumero = true;
    });
  }

  // Limpia todo — vuelve al estado inicial
  void _limpiar() {
    setState(() {
      _display     = '0';
      _numero1     = 0;
      _numero2     = 0;
      _operador    = '';
      _nuevoNumero = true;
    });
  }

  // Cambia el signo del número en pantalla
  void _cambiarSigno() {

    // Si el display es "0", no cambia nada
    setState(() {
      double valor = double.parse(_display);
      _display = (-valor).toString().replaceAll('.0', '');
    });
  }

// ── Widget auxiliar: botón de la calculadora ─────────────────
  Widget _buildBoton(
    String etiqueta, {
    Color? color,
    Color? colorTexto,
    VoidCallback? alPresionar, // ← Esta es la función que pasas desde abajo
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: ElevatedButton(
          onPressed: alPresionar, // ← CAMBIO AQUÍ: Ejecuta la función correspondiente (o se queda deshabilitado si es null)
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF2D2D2D),
            foregroundColor: colorTexto ?? Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 2,
          ),
          child: Text(
            etiqueta,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  // ── build: construcción visual ────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        title: const Text('Calculadora Móvil'),
        backgroundColor: const Color.fromARGB(255, 4, 69, 165),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Acerca de',
            onPressed: () {
              // CAMBIO AQUÍ: Ahora la navegación al "Acerca de" solo ocurre al tocar este ícono
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [

          // ── DISPLAY ──────────────────────────────────────────
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Operador activo
                  Text(
                    _operador,
                    style: TextStyle(color: Colors.deepPurple[300], fontSize: 28),
                  ),
                  const SizedBox(height: 4),
                  // Número principal
                  Text(
                    _display,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── SEPARADOR ────────────────────────────────────────
          Divider(color: Colors.grey[800], thickness: 1, height: 1),

          // ── BOTONES ──────────────────────────────────────────
          // Fila 1: C, ±, %, /
              Row(children: [
                _buildBoton('C',  color: const Color(0xFFFF3B30), alPresionar: _limpiar),
                _buildBoton('±',  color: const Color(0xFF3A3A3C), alPresionar: _cambiarSigno),
                _buildBoton('%',  color: const Color(0xFF3A3A3C), alPresionar: () => _presionarOperador('%')),
                _buildBoton('/',  color: const Color.fromARGB(255, 231, 36, 10),        alPresionar: () => _presionarOperador('/')),
              ]),
              Row(children: [
                _buildBoton('7', alPresionar: () => _presionarNumero('7')),
                _buildBoton('8', alPresionar: () => _presionarNumero('8')),
                _buildBoton('9', alPresionar: () => _presionarNumero('9')),
                _buildBoton('*', color: const Color.fromARGB(255, 224, 75, 6), alPresionar: () => _presionarOperador('*')),
              ]),
              Row(children: [
                _buildBoton('4', alPresionar: () => _presionarNumero('4')),
                _buildBoton('5', alPresionar: () => _presionarNumero('5')),
                _buildBoton('6', alPresionar: () => _presionarNumero('6')),
                _buildBoton('-', color: const Color.fromARGB(255, 212, 38, 8), alPresionar: () => _presionarOperador('-')),
              ]),
              Row(children: [
                _buildBoton('1', alPresionar: () => _presionarNumero('1')),
                _buildBoton('2', alPresionar: () => _presionarNumero('2')),
                _buildBoton('3', alPresionar: () => _presionarNumero('3')),
                _buildBoton('+', color: const Color.fromARGB(255, 228, 59, 8), alPresionar: () => _presionarOperador('+')),
              ]),
              Row(children: [
                _buildBoton('0', alPresionar: () => _presionarNumero('0')),
                _buildBoton('.', alPresionar: () => _presionarNumero('.')),
                _buildBoton('=', color: const Color.fromARGB(255, 2, 17, 153), alPresionar: _calcularResultado),
              ]),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}