# Calculadora Móvil - Flutter 📱

Una aplicación de calculadora móvil multiplataforma intuitiva y moderna desarrollada con el framework Flutter y el lenguaje Dart. Cuenta con un diseño elegante en modo oscuro ("Dark Mode") inspirado en interfaces minimalistas, y soporta operaciones aritméticas básicas, manejo de decimales y control de estados en tiempo real.

---

## 🛠️ Requisitos Previos (¿Qué necesitas instalar?)

Para poder compilar, probar y ejecutar esta aplicación en tu computadora, es necesario preparar un entorno de desarrollo móvil. Sigue esta lista detallada:

### 1. El Motor del Proyecto (SDKs)
* **Flutter SDK:** Es el kit de herramientas que traduce tu código Dart en una app real. Debes descargar la versión estable desde la [Página Oficial de Flutter](https://docs.flutter.dev/get-started/install) y configurar sus variables de entorno en tu sistema.
* **Java Development Kit (JDK):** Flutter necesita Java para construir el paquete de la aplicación Android. Se recomienda instalar **JDK 11 o superior**.

### 2. Entorno de Android (Android Studio & SDK)
* **Android Studio:** Es el programa oficial de Google para crear aplicaciones de Android. Debes descargarlo e instalarlo.
* **Android SDK (Software Development Kit):** Durante la instalación de Android Studio, se te pedirá instalar los componentes del SDK de Android, las *Build Tools* y las herramientas de la plataforma. **Esto es obligatorio**, ya que contiene los archivos necesarios para que tu computadora entienda el sistema operativo Android.
* **Android Virtual Device (AVD) / Emulador:** Dentro de Android Studio, puedes ir al *Device Manager* (Administrador de Dispositivos) para crear un teléfono virtual donde verás correr tu calculadora si no tienes un teléfono físico a la mano.

### 3. Editor de Código (Visual Studio Code)
Si prefieres programar en un entorno ligero, utiliza **VS Code**. Para que reconozca el proyecto correctamente, ve a la sección de extensiones (el ícono de cuatro cuadrados en el lateral izquierdo) e instala:
* **Flutter** (Desarrollada por Dart Code): Activa el soporte completo para crear, depurar y diseñar tus pantallas.
* **Dart** (Se instala automáticamente con la de Flutter): Activa el autocompletado de código y la detección de errores.

---

## 📂 Estructura del Proyecto

El proyecto está organizado bajo la arquitectura oficial de Flutter de la siguiente manera:

```text
CALCULADORA_FLUTTER/
├── .dart_tool/                  # Archivos temporales y de caché generados automáticamente por Dart.
├── .github/                     # Configuraciones internas para automatizaciones en la nube (si aplican).
├── .idea/                       # Configuraciones visuales internas si abres el proyecto con Android Studio.
├── android/                     # Contiene todo el código nativo de Android. Aquí se genera el archivo .apk final.
├── build/                       # Carpeta donde se guardan los archivos compilados listos para instalar.
├── ios/                         # Código nativo para dispositivos Apple (requiere una computadora Mac para compilar).
├── lib/                         # 🌟 LA CARPETA MÁS IMPORTANTE (Aquí está tu código fuente)
│   ├── main.dart                # Punto de entrada de la app, lógica matemática y diseño de la calculadora.
│   └── about_screen.dart        # Pantalla secundaria que muestra la información "Acerca de".
├── linux/                       # Archivos necesarios para ejecutar la app como programa nativo de Linux.
├── macos/                       # Archivos necesarios para ejecutar la app como programa nativo de macOS.
├── test/                        # Espacio dedicado para crear pruebas automáticas de tu código.
├── web/                         # Archivos para renderizar y abrir la calculadora en cualquier navegador de internet.
├── windows/                     # Archivos necesarios para ejecutar la app como un instalador (.exe) de Windows.
├── .gitignore                   # Lista que le dice a Git qué archivos pesados o privados no debe subir a internet.
├── .metadata                    # Archivo de control interno para que Flutter sepa en qué versión está el proyecto.
├── analysis_options.yaml        # Reglas que analizan tu código y te avisan si tienes malas prácticas de programación.
├── calculadora_movil.iml        # Archivo de configuración técnica del editor de código.
├── pubspec.lock                 # Historial estricto con las versiones exactas instaladas de cada librería.
├── pubspec.yaml                 # 📜 EL ARCHIVO CONFIGURADOR (Aquí cambias el nombre de la app, versión y librerías).
└── README.md                    # Este manual de instrucciones.