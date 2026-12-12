import 'package:flutter/material.dart'; // Importa los widgets y temas de Material Design de Flutter.
import 'package:henry_moreira_examen_6sx/diseno/login.dart'; // Importa la pantalla inicial LoginScreen del proyecto.

const Color _colorVerdePrincipal = Color(0xFF287A4C); // Define la constante del color principal verde #287A4C.

void main() { // Punto de entrada principal de la aplicación Flutter.
  runApp(const MyApp()); // Inicia la ejecución montando el widget raíz constante MyApp.
} // Cierra la función main.

class MyApp extends StatelessWidget { // Declara el widget raíz de la aplicación como StatelessWidget.
  const MyApp({super.key}); // Constructor constante que recibe la clave del widget padre.

  @override // Indica que este método sobrescribe build de StatelessWidget.
  Widget build(BuildContext context) { // Construye la configuración global de la aplicación.
    return MaterialApp( // Retorna el contenedor principal basado en Material Design.
      debugShowCheckedModeBanner: false, // Oculta la etiqueta roja de depuración en la esquina superior derecha.
      title: 'Acceso · AgroInsumos', // Define el título descriptivo de la aplicación.
      theme: ThemeData( // Configura el tema visual global de la aplicación.
        useMaterial3: true, // Habilita los estilos y componentes de Material Design 3.
        colorScheme: ColorScheme.fromSeed( // Genera la paleta de colores a partir del color semilla.
          seedColor: _colorVerdePrincipal, // Define el verde #287A4C como color semilla principal.
          primary: _colorVerdePrincipal, // Establece explícitamente el color primario verde.
          surface: Colors.white, // Define el blanco como color de superficie base.
        ), // Cierra la configuración de ColorScheme.fromSeed.
        scaffoldBackgroundColor: Colors.white, // Establece el fondo blanco por defecto para todos los Scaffold.
        appBarTheme: const AppBarTheme( // Configura el estilo global de las barras superiores AppBar.
          backgroundColor: _colorVerdePrincipal, // Aplica el color verde principal al fondo de los AppBar.
          foregroundColor: Colors.white, // Aplica el color blanco al texto e íconos de los AppBar.
          centerTitle: true, // Centra los títulos de los AppBar de forma predeterminada.
        ), // Cierra la configuración de AppBarTheme.
        inputDecorationTheme: InputDecorationTheme( // Configura el estilo global para los campos de texto.
          border: OutlineInputBorder( // Establece un borde delineado por defecto en los campos.
            borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
          ), // Cierra el OutlineInputBorder predeterminado.
          focusedBorder: OutlineInputBorder( // Establece el borde cuando un campo recibe el foco.
            borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
            borderSide: const BorderSide( // Configura el color y grosor del borde activo.
              color: _colorVerdePrincipal, // Usa el color verde principal para destacar el enfoque.
              width: 2.0, // Establece un grosor de 2 píxeles lógicos.
            ), // Cierra el BorderSide del tema de campos.
          ), // Cierra el OutlineInputBorder enfocado del tema.
        ), // Cierra la configuración de InputDecorationTheme.
        elevatedButtonTheme: ElevatedButtonThemeData( // Configura el estilo global de los botones elevados.
          style: ElevatedButton.styleFrom( // Crea el ButtonStyle base para ElevatedButton.
            backgroundColor: _colorVerdePrincipal, // Aplica el color verde principal al fondo del botón.
            foregroundColor: Colors.white, // Aplica el color blanco al contenido del botón.
            minimumSize: const Size( // Define el tamaño mínimo predeterminado de los botones.
              double.infinity, // Extiende el botón al ancho completo disponible.
              50.0, // Establece una altura mínima cómoda de 50 píxeles lógicos.
            ), // Cierra la definición de Size.
            shape: RoundedRectangleBorder( // Define la forma rectangular con bordes redondeados.
              borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
            ), // Cierra el RoundedRectangleBorder del tema.
          ), // Cierra ElevatedButton.styleFrom.
        ), // Cierra la configuración de ElevatedButtonThemeData.
      ), // Cierra la configuración de ThemeData.
      home: const LoginScreen(), // Establece LoginScreen como la pantalla inicial de la aplicación.
    ); // Cierra el widget MaterialApp.
  } // Cierra el método build.
} // Cierra la clase MyApp.
