# Examen práctico – Sistema de Acceso y Registro de Clientes | AgroInsumos

## Información académica

- **Institución:** Universidad Agraria del Ecuador
- **Carrera:** Ciencias de la Computación – Modalidad en Línea
- **Materia:** Lenguaje de Programación 5
- **Docente:** Ing. Bryan Vélez MSc.
- **Curso:** Sexto semestre
- **Estudiante:** Henry Moreira
- **Modalidad del examen:** Individual

## Descripción y objetivo del proyecto

**AgroInsumos** es una aplicación móvil desarrollada en **Flutter** y **Dart** como parte del examen práctico individual de la asignatura *Lenguaje de Programación 5*.

El objetivo del proyecto es demostrar el dominio de los fundamentos de desarrollo de interfaces móviles con Flutter: manejo de estado en widgets con estado (`StatefulWidget`), captura y control de texto mediante `TextEditingController`, validación condicional, navegación entre pantallas con paso de parámetros, actualización dinámica de la interfaz con `setState()`, gestión del ciclo de vida con `dispose()` y verificación automatizada mediante pruebas de widgets.

La interfaz utiliza una identidad visual limpia con color principal verde `#287A4C`, fondo blanco, campos con bordes redondeados y diseño adaptable al teclado en pantalla.

## Funcionalidades implementadas

- **Login con validación de credenciales:** pantalla `LoginScreen` con título `"Acceso · AgroInsumos"`, dos campos de texto (`Usuario` y `Contraseña` con `obscureText: true`) y validación mediante condicional `if`.
- **Notificación con `SnackBar` para credenciales incorrectas:** muestra el mensaje exacto `"Usuario o contraseña incorrectos"` cuando los datos de acceso no coinciden.
- **Navegación y paso de datos del usuario:** transición hacia `RegistroScreen` utilizando `Navigator.push` y `MaterialPageRoute`, enviando el usuario ingresado mediante el parámetro obligatorio `required this.usuario`.
- **Saludo personalizado:** visualización en la parte superior del formulario de registro del mensaje `"Bienvenido, <usuario>"` en color verde `#287A4C` y negrita.
- **Formulario de registro de clientes:** pantalla `RegistroScreen` con título `"Registro de Cliente"` y tres campos independientes (`Nombre completo`, `Cédula` con teclado numérico conservando los ceros iniciales como `String`, y `Ciudad`).
- **Visualización y actualización de datos mediante `setState()`:** al presionar el botón `"Mostrar datos"`, se muestra debajo del formulario un contenedor destacado en verde claro con borde verde y el encabezado `"DATOS REGISTRADOS"`, que se actualiza dinámicamente cada vez que se modifican los campos y se vuelve a presionar el botón.

## Almacenamiento de datos

> **Nota importante:** Los datos ingresados en el formulario se mantienen **únicamente en memoria** durante la ejecución actual de la pantalla. Este proyecto **no utiliza bases de datos** ni mecanismos de almacenamiento persistente.

## Conceptos de Flutter y Dart aplicados

- Arquitectura básica de aplicaciones Flutter (`main()`, `MaterialApp`, `ThemeData` con Material 3 y `Scaffold`).
- Uso de `StatelessWidget` y `StatefulWidget`, junto con su objeto `State`.
- Gestión del estado local mediante `setState()`.
- Control de entradas de texto con `TextEditingController` y liberación de memoria en `dispose()`.
- Navegación imperativa con `Navigator.push` y `MaterialPageRoute`, pasando argumentos tipados entre pantallas.
- Manejo de `TextField`, `InputDecoration`, `OutlineInputBorder`, `obscureText` y `TextInputType.number` manteniendo el valor como `String`.
- Retroalimentación al usuario con `ScaffoldMessenger` y `SnackBar`.
- Diseño adaptable al teclado mediante `SafeArea` y `SingleChildScrollView`.
- Buenas prácticas de Dart y Flutter con constructores `const`, `super.key` y seguridad nula (*null safety*).
- Pruebas automatizadas de interfaz con `flutter_test` (`WidgetTester`, `find`, `expect`).

## Estructura de los archivos principales

```text
henry_moreira_examen_6sx/
├── lib/
│   ├── main.dart              # Punto de entrada, tema visual global y pantalla inicial LoginScreen
│   └── diseno/
│       ├── login.dart         # Pantalla LoginScreen con validación, SnackBar y navegación
│       └── registro.dart      # Pantalla RegistroScreen con saludo, formulario y vista de datos
├── test/
│   └── widget_test.dart       # Suite de 5 pruebas automatizadas de widgets
├── pubspec.yaml               # Configuración del proyecto y dependencias base de Flutter
└── README.md                  # Documentación académica y técnica del proyecto
```

## Instrucciones de instalación y ejecución

### Requisitos previos

- Flutter SDK instalado y configurado en el `PATH`.
- Android Studio con un emulador Android configurado o un dispositivo físico conectado.

### Pasos para ejecutar el proyecto

1. Abrir una terminal en la raíz del proyecto:
   ```bash
   cd D:\FlutterProjects\henry_moreira_examen_6sx
   ```
2. Descargar las dependencias del proyecto:
   ```bash
   flutter pub get
   ```
3. Ejecutar la aplicación en el emulador o dispositivo conectado:
   ```bash
   flutter run
   ```
4. Ejecutar el análisis estático del código:
   ```bash
   flutter analyze
   ```
5. Ejecutar las pruebas automatizadas:
   ```bash
   flutter test
   ```

## Credenciales de demostración

Para acceder desde la pantalla **Acceso · AgroInsumos** hacia **Registro de Cliente**, utilice las siguientes credenciales:

- **Usuario:** `HENRY MOREIRA`
- **Contraseña:** `1234`

## Resultados de las verificaciones

- **Pruebas automatizadas (`flutter test`):** 5 de 5 pruebas aprobadas, cubriendo visualización de Login, rechazo de credenciales incorrectas con `SnackBar`, acceso válido y saludo personalizado, despliegue de datos registrados y actualización dinámica al modificar el formulario.
- **Análisis estático (`flutter analyze`):** superado sin errores, advertencias ni mensajes de información.
- **Comprobación en emulador Android:** funcionamiento verificado directamente en el emulador Android (validación de acceso, navegación, ingreso de datos, teclado y renderizado visual).
- **Documentación del código:** todo el código fuente (`lib/`) y las pruebas automatizadas (`test/`) se encuentran comentados línea por línea en español.
