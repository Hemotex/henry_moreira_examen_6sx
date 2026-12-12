import 'package:flutter/material.dart'; // Importa los widgets de Material Design necesarios para localizar elementos en las pruebas.
import 'package:flutter_test/flutter_test.dart'; // Importa las utilidades de pruebas de widgets de Flutter.
import 'package:henry_moreira_examen_6sx/diseno/login.dart'; // Importa LoginScreen para verificar su presencia en el árbol de widgets.
import 'package:henry_moreira_examen_6sx/diseno/registro.dart'; // Importa RegistroScreen para verificar la navegación desde Login.
import 'package:henry_moreira_examen_6sx/main.dart'; // Importa el widget raíz MyApp de la aplicación.

void main() { // Punto de entrada principal para ejecutar la suite de pruebas de widgets.
  testWidgets( // Define la primera prueba para comprobar la visualización inicial de Login.
    'Muestra correctamente la pantalla Login con sus campos y botón', // Descripción de la prueba de visualización de Login.
    (WidgetTester tester) async { // Callback asíncrono que recibe el controlador de pruebas WidgetTester.
      await tester.pumpWidget(const MyApp()); // Renderiza el widget raíz MyApp en el entorno de pruebas.

      expect(find.byType(LoginScreen), findsOneWidget); // Verifica que LoginScreen sea la pantalla inicial mostrada.
      expect(find.text('Acceso · AgroInsumos'), findsOneWidget); // Verifica que el título exacto del AppBar aparezca en pantalla.
      expect(find.widgetWithText(TextField, 'Usuario'), findsOneWidget); // Verifica que exista el campo de texto con etiqueta Usuario.
      expect(find.widgetWithText(TextField, 'Contraseña'), findsOneWidget); // Verifica que exista el campo de texto con etiqueta Contraseña.
      expect(find.widgetWithText(ElevatedButton, 'Ingresar'), findsOneWidget); // Verifica que exista el botón elevado con el texto Ingresar.

      final TextField campoClave = tester.widget<TextField>( // Obtiene la instancia del widget TextField correspondiente a Contraseña.
        find.widgetWithText(TextField, 'Contraseña'), // Localiza el campo de texto por su etiqueta Contraseña.
      ); // Cierra la llamada a tester.widget.
      expect(campoClave.obscureText, isTrue); // Verifica que el campo de contraseña tenga obscureText activado en true.
    }, // Cierra el callback de la prueba de visualización de Login.
  ); // Cierra la declaración de la primera prueba testWidgets.

  testWidgets( // Define la segunda prueba para verificar el rechazo de credenciales incorrectas.
    'Rechaza credenciales incorrectas mostrando el SnackBar esperado', // Descripción de la prueba de credenciales inválidas.
    (WidgetTester tester) async { // Callback asíncrono que ejecuta la interacción con credenciales incorrectas.
      await tester.pumpWidget(const MyApp()); // Renderiza la aplicación iniciando en LoginScreen.

      await tester.enterText( // Ingresa un nombre de usuario incorrecto en el campo Usuario.
        find.widgetWithText(TextField, 'Usuario'), // Localiza el campo de texto de Usuario.
        'USUARIO INVALIDO', // Texto de usuario no autorizado para probar el rechazo.
      ); // Cierra la llamada a enterText del campo Usuario.
      await tester.enterText( // Ingresa una contraseña incorrecta en el campo Contraseña.
        find.widgetWithText(TextField, 'Contraseña'), // Localiza el campo de texto de Contraseña.
        '9999', // Clave incorrecta para provocar el mensaje de error.
      ); // Cierra la llamada a enterText del campo Contraseña.
      await tester.tap( // Simula la pulsación sobre el botón Ingresar.
        find.widgetWithText(ElevatedButton, 'Ingresar'), // Localiza el botón elevado Ingresar.
      ); // Cierra la llamada a tap del botón Ingresar.
      await tester.pump(); // Avanza un cuadro para que se muestre el SnackBar de error.

      expect(find.byType(SnackBar), findsOneWidget); // Verifica que se despliegue un widget SnackBar en pantalla.
      expect(find.text('Usuario o contraseña incorrectos'), findsOneWidget); // Verifica el mensaje exacto de error dentro del SnackBar.
      expect(find.byType(RegistroScreen), findsNothing); // Verifica que no se haya navegado hacia RegistroScreen.
    }, // Cierra el callback de la prueba de credenciales incorrectas.
  ); // Cierra la declaración de la segunda prueba testWidgets.

  testWidgets( // Define la tercera prueba para comprobar el acceso correcto y el saludo personalizado.
    'Permite el acceso con credenciales correctas y muestra el saludo personalizado', // Descripción de la prueba de inicio de sesión válido.
    (WidgetTester tester) async { // Callback asíncrono que valida el flujo de acceso exitoso.
      await tester.pumpWidget(const MyApp()); // Renderiza la aplicación iniciando en LoginScreen.

      await tester.enterText( // Ingresa el usuario autorizado en el campo Usuario.
        find.widgetWithText(TextField, 'Usuario'), // Localiza el campo de texto de Usuario.
        'HENRY MOREIRA', // Credencial de usuario válida definida en el examen.
      ); // Cierra la llamada a enterText del usuario válido.
      await tester.enterText( // Ingresa la contraseña autorizada en el campo Contraseña.
        find.widgetWithText(TextField, 'Contraseña'), // Localiza el campo de texto de Contraseña.
        '1234', // Credencial de contraseña válida definida en el examen.
      ); // Cierra la llamada a enterText de la contraseña válida.
      await tester.tap( // Simula la pulsación sobre el botón Ingresar.
        find.widgetWithText(ElevatedButton, 'Ingresar'), // Localiza el botón elevado Ingresar.
      ); // Cierra la llamada a tap del botón Ingresar.
      await tester.pumpAndSettle(); // Espera a que finalice la animación de navegación hacia RegistroScreen.

      expect(find.byType(RegistroScreen), findsOneWidget); // Verifica que RegistroScreen se haya cargado correctamente.
      expect(find.text('Registro de Cliente'), findsOneWidget); // Verifica que el título exacto del AppBar sea Registro de Cliente.
      expect(find.text('Bienvenido, HENRY MOREIRA'), findsOneWidget); // Verifica que se muestre el saludo personalizado con el usuario ingresado.
    }, // Cierra el callback de la prueba de acceso correcto.
  ); // Cierra la declaración de la tercera prueba testWidgets.

  testWidgets( // Define la cuarta prueba para comprobar el registro y visualización de datos.
    'Registra y muestra los datos ingresados al presionar Mostrar datos', // Descripción de la prueba de visualización de resultados.
    (WidgetTester tester) async { // Callback asíncrono que verifica el formulario de RegistroScreen.
      await tester.pumpWidget(const MyApp()); // Renderiza la aplicación completa desde MyApp.

      await tester.enterText( // Ingresa el usuario válido para acceder a RegistroScreen.
        find.widgetWithText(TextField, 'Usuario'), // Localiza el campo Usuario en LoginScreen.
        'HENRY MOREIRA', // Usuario autorizado para ingresar.
      ); // Cierra la llamada a enterText del usuario.
      await tester.enterText( // Ingresa la contraseña válida para acceder a RegistroScreen.
        find.widgetWithText(TextField, 'Contraseña'), // Localiza el campo Contraseña en LoginScreen.
        '1234', // Contraseña autorizada para ingresar.
      ); // Cierra la llamada a enterText de la contraseña.
      await tester.tap( // Pulsa el botón Ingresar para navegar al formulario de registro.
        find.widgetWithText(ElevatedButton, 'Ingresar'), // Localiza el botón Ingresar.
      ); // Cierra la llamada a tap del botón Ingresar.
      await tester.pumpAndSettle(); // Espera la transición completa hacia RegistroScreen.

      expect(find.text('DATOS REGISTRADOS'), findsNothing); // Verifica que el contenedor de resultados no sea visible antes de presionar el botón.

      await tester.enterText( // Ingresa el nombre completo del cliente.
        find.widgetWithText(TextField, 'Nombre completo'), // Localiza el campo Nombre completo.
        'Carlos Pérez', // Nombre de prueba para el registro.
      ); // Cierra la llamada a enterText de Nombre completo.
      await tester.enterText( // Ingresa una cédula con cero inicial para comprobar conservación como String.
        find.widgetWithText(TextField, 'Cédula'), // Localiza el campo Cédula.
        '0912345678', // Número de cédula de prueba que comienza con cero.
      ); // Cierra la llamada a enterText de Cédula.
      await tester.enterText( // Ingresa la ciudad del cliente.
        find.widgetWithText(TextField, 'Ciudad'), // Localiza el campo Ciudad.
        'Guayaquil', // Ciudad de prueba para el registro.
      ); // Cierra la llamada a enterText de Ciudad.
      await tester.ensureVisible( // Asegura que el botón Mostrar datos sea visible antes de pulsarlo.
        find.widgetWithText(ElevatedButton, 'Mostrar datos'), // Localiza el botón Mostrar datos.
      ); // Cierra la llamada a ensureVisible del botón.
      await tester.tap( // Simula la pulsación sobre el botón Mostrar datos.
        find.widgetWithText(ElevatedButton, 'Mostrar datos'), // Localiza el botón elevado Mostrar datos.
      ); // Cierra la llamada a tap del botón Mostrar datos.
      await tester.pump(); // Reconstruye la pantalla tras ejecutar setState.

      expect(find.text('DATOS REGISTRADOS'), findsOneWidget); // Verifica que aparezca el encabezado DATOS REGISTRADOS.
      expect( // Verifica que el resumen muestre exactamente los tres datos ingresados.
        find.text('Nombre: Carlos Pérez\nCédula: 0912345678\nCiudad: Guayaquil'), // Texto esperado dentro del contenedor de resultados.
        findsOneWidget, // Confirma que el texto aparece una vez en pantalla.
      ); // Cierra la verificación expect del texto mostrado.
    }, // Cierra el callback de la prueba de registro y visualización.
  ); // Cierra la declaración de la cuarta prueba testWidgets.

  testWidgets( // Define la quinta prueba para verificar la actualización al modificar los datos.
    'Actualiza los resultados al modificar los datos y presionar nuevamente Mostrar datos', // Descripción de la prueba de actualización de datos.
    (WidgetTester tester) async { // Callback asíncrono que comprueba la actualización dinámica con setState.
      await tester.pumpWidget(const MyApp()); // Renderiza la aplicación iniciando en LoginScreen.

      await tester.enterText( // Ingresa el usuario autorizado en LoginScreen.
        find.widgetWithText(TextField, 'Usuario'), // Localiza el campo Usuario.
        'HENRY MOREIRA', // Usuario autorizado para ingresar.
      ); // Cierra la llamada a enterText del usuario.
      await tester.enterText( // Ingresa la contraseña autorizada en LoginScreen.
        find.widgetWithText(TextField, 'Contraseña'), // Localiza el campo Contraseña.
        '1234', // Contraseña autorizada para ingresar.
      ); // Cierra la llamada a enterText de la contraseña.
      await tester.tap( // Pulsa el botón Ingresar para acceder a RegistroScreen.
        find.widgetWithText(ElevatedButton, 'Ingresar'), // Localiza el botón Ingresar.
      ); // Cierra la llamada a tap del botón Ingresar.
      await tester.pumpAndSettle(); // Espera a que termine la transición hacia RegistroScreen.

      await tester.enterText( // Ingresa el primer nombre de prueba.
        find.widgetWithText(TextField, 'Nombre completo'), // Localiza el campo Nombre completo.
        'Carlos Pérez', // Primer valor ingresado en Nombre completo.
      ); // Cierra la llamada a enterText del primer nombre.
      await tester.enterText( // Ingresa la primera cédula de prueba.
        find.widgetWithText(TextField, 'Cédula'), // Localiza el campo Cédula.
        '0912345678', // Primer valor ingresado en Cédula.
      ); // Cierra la llamada a enterText de la primera cédula.
      await tester.enterText( // Ingresa la primera ciudad de prueba.
        find.widgetWithText(TextField, 'Ciudad'), // Localiza el campo Ciudad.
        'Guayaquil', // Primer valor ingresado en Ciudad.
      ); // Cierra la llamada a enterText de la primera ciudad.
      await tester.tap( // Pulsa por primera vez el botón Mostrar datos.
        find.widgetWithText(ElevatedButton, 'Mostrar datos'), // Localiza el botón Mostrar datos.
      ); // Cierra la llamada a tap del botón Mostrar datos.
      await tester.pump(); // Actualiza la interfaz para reflejar el primer conjunto de datos.

      expect( // Comprueba que se muestren inicialmente los primeros datos registrados.
        find.text('Nombre: Carlos Pérez\nCédula: 0912345678\nCiudad: Guayaquil'), // Primer resumen esperado en pantalla.
        findsOneWidget, // Confirma la presencia del primer resumen.
      ); // Cierra la verificación del primer resumen.

      await tester.enterText( // Reemplaza el texto del campo Nombre completo con un nuevo nombre.
        find.widgetWithText(TextField, 'Nombre completo'), // Localiza el campo Nombre completo.
        'María López', // Nuevo valor de nombre para probar la actualización.
      ); // Cierra la llamada a enterText del nuevo nombre.
      await tester.enterText( // Reemplaza el texto del campo Cédula con una nueva cédula.
        find.widgetWithText(TextField, 'Cédula'), // Localiza el campo Cédula.
        '0102030405', // Nuevo valor de cédula con cero inicial.
      ); // Cierra la llamada a enterText de la nueva cédula.
      await tester.enterText( // Reemplaza el texto del campo Ciudad con una nueva ciudad.
        find.widgetWithText(TextField, 'Ciudad'), // Localiza el campo Ciudad.
        'Milagro', // Nuevo valor de ciudad para probar la actualización.
      ); // Cierra la llamada a enterText de la nueva ciudad.
      await tester.tap( // Pulsa nuevamente el botón Mostrar datos para refrescar el contenedor.
        find.widgetWithText(ElevatedButton, 'Mostrar datos'), // Localiza el botón Mostrar datos.
      ); // Cierra la llamada a tap del botón Mostrar datos.
      await tester.pump(); // Reconstruye el árbol de widgets con el estado actualizado.

      expect( // Verifica que los datos anteriores ya no aparezcan en pantalla.
        find.text('Nombre: Carlos Pérez\nCédula: 0912345678\nCiudad: Guayaquil'), // Resumen anterior que debe haberse reemplazado.
        findsNothing, // Confirma que el texto antiguo desapareció.
      ); // Cierra la verificación de ausencia de los datos anteriores.
      expect( // Verifica que el contenedor muestre los nuevos datos actualizados.
        find.text('Nombre: María López\nCédula: 0102030405\nCiudad: Milagro'), // Resumen actualizado esperado en pantalla.
        findsOneWidget, // Confirma la presencia del resumen actualizado.
      ); // Cierra la verificación de los datos actualizados.
    }, // Cierra el callback de la prueba de actualización de resultados.
  ); // Cierra la declaración de la quinta prueba testWidgets.
} // Cierra la función main de pruebas.
