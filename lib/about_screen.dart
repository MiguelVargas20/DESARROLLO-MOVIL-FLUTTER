// lib/about_screen.dart
import 'package:flutter/material.dart';
// ← agregar esta línea

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        title: const Text('Acerca de'),
        backgroundColor: const Color.fromARGB(255, 2, 119, 228),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context), // ← regresar
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // Ícono de la app
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 238, 5, 5),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.calculate_rounded,
                size: 56,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Calculadora Móvil',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Versión 1.0.0',
              style: TextStyle(color: Colors.grey[400], fontSize: 16),
            ),

            const SizedBox(height: 32),
            Divider(color: Colors.grey[700]),
            const SizedBox(height: 24),

            Text(
              'Aplicación desarrollada por Neida Rocio'
              'en el programa de Análisis y Desarrollo de Software del SENA.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[300], fontSize: 15, height: 1.6),
            ),

            const SizedBox(height: 16),

            _infoFila(Icons.code,           'Tecnología',   'Flutter + Dart'),
            _infoFila(Icons.person_outline,  'Desarrollador', 'Aprendiz SENA'),
            _infoFila(Icons.calendar_today,  'Año',          '2026'),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Volver a la calculadora'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 4, 44, 177),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar: fila de información
  Widget _infoFila(IconData icono, String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icono, color: Colors.deepPurple[300], size: 20),
          const SizedBox(width: 12),
          Text('$etiqueta: ', style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(valor, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}