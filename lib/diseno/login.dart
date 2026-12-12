import 'package:flutter/material.dart'; // Importa los widgets y utilidades de Material Design de Flutter.
import 'package:henry_moreira_examen_6sx/diseno/registro.dart'; // Importa la pantalla RegistroScreen para navegar tras un acceso exitoso.

const Color _colorPrincipalVerde = Color(0xFF287A4C); // Define la constante del color principal verde institucional.

class LoginScreen extends StatefulWidget { // Declara la pantalla de inicio de sesión como StatefulWidget.
  const LoginScreen({super.key}); // Constructor constante que recibe la clave del widget padre.

  @override // Indica que este método sobrescribe createState de StatefulWidget.
  State<LoginScreen> createState() => _LoginScreenState(); // Crea y retorna la instancia del estado de LoginScreen.
} // Cierra la declaración de la clase LoginScreen.

class _LoginScreenState extends State<LoginScreen> { // Declara la clase privada de estado para LoginScreen.
  final TextEditingController ctrlUsuario = TextEditingController(); // Controlador para gestionar el texto del campo de usuario.
  final TextEditingController ctrlClave = TextEditingController(); // Controlador para gestionar el texto del campo de contraseña.

  @override // Indica que este método sobrescribe dispose de State.
  void dispose() { // Método del ciclo de vida para liberar recursos al destruir el estado.
    ctrlUsuario.dispose(); // Libera la memoria ocupada por el controlador de usuario.
    ctrlClave.dispose(); // Libera la memoria ocupada por el controlador de contraseña.
    super.dispose(); // Invoca el método dispose de la clase padre State.
  } // Cierra el método dispose.

  void _validarCredenciales() { // Método privado que valida el usuario y la contraseña ingresados.
    final String usuario = ctrlUsuario.text.trim(); // Obtiene el texto del usuario eliminando espacios al inicio y al final.
    final String clave = ctrlClave.text; // Obtiene el texto exacto ingresado en el campo de contraseña.

    if (usuario == 'HENRY MOREIRA' && clave == '1234') { // Evalúa si las credenciales ingresadas coinciden con las autorizadas.
      Navigator.push( // Navega apilando la pantalla de registro sobre la pantalla actual de Login.
        context, // Proporciona el contexto actual de construcción al navegador.
        MaterialPageRoute<void>( // Crea una ruta con transición estándar de Material Design.
          builder: (BuildContext context) => RegistroScreen( // Callback que construye la pantalla de destino RegistroScreen.
            usuario: ctrlUsuario.text, // Envía el texto ingresado en el controlador de usuario a RegistroScreen.
          ), // Cierra la instanciación de RegistroScreen.
        ), // Cierra el constructor de MaterialPageRoute.
      ); // Cierra la llamada a Navigator.push.
    } else { // Ejecuta esta rama cuando el usuario o la contraseña son incorrectos.
      ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Oculta cualquier SnackBar visible antes de mostrar el nuevo mensaje.
      ScaffoldMessenger.of(context).showSnackBar( // Muestra un mensaje emergente en la parte inferior de la pantalla.
        const SnackBar( // Construye el SnackBar constante de error de autenticación.
          content: Text( // Define el contenido textual del SnackBar.
            'Usuario o contraseña incorrectos', // Mensaje exacto mostrado cuando fallan las credenciales.
          ), // Cierra el widget Text del SnackBar.
        ), // Cierra el constructor de SnackBar.
      ); // Cierra la llamada a showSnackBar.
    } // Cierra el bloque condicional if-else.
  } // Cierra el método _validarCredenciales.

  @override // Indica que este método sobrescribe build de State.
  Widget build(BuildContext context) { // Construye y retorna la interfaz gráfica de la pantalla de Login.
    return Scaffold( // Retorna la estructura visual principal de la pantalla.
      backgroundColor: Colors.white, // Establece el color de fondo blanco para la pantalla.
      appBar: AppBar( // Configura la barra superior de navegación.
        backgroundColor: _colorPrincipalVerde, // Aplica el color verde principal al fondo del AppBar.
        foregroundColor: Colors.white, // Aplica el color blanco al texto e íconos del AppBar.
        centerTitle: true, // Centra el título dentro de la barra superior.
        title: const Text( // Define el widget de texto del título del AppBar.
          'Acceso · AgroInsumos', // Título exacto solicitado para la pantalla de acceso.
        ), // Cierra el widget Text del título.
      ), // Cierra la configuración de AppBar.
      body: SafeArea( // Protege el contenido contra áreas del sistema como notch o barras.
        child: Center( // Centra el formulario vertical y horizontalmente en el espacio disponible.
          child: SingleChildScrollView( // Permite desplazar la vista para adaptarse cuando aparece el teclado.
            padding: const EdgeInsets.all(24.0), // Aplica un relleno uniforme alrededor del contenido del formulario.
            child: Column( // Organiza los elementos del formulario en una columna vertical.
              mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente los hijos dentro de la columna.
              crossAxisAlignment: CrossAxisAlignment.stretch, // Extiende los elementos al ancho completo disponible.
              children: <Widget>[ // Lista de widgets hijos que conforman el formulario de acceso.
                const Icon( // Muestra un ícono representativo del sistema agrícola.
                  Icons.eco, // Selecciona el ícono de hoja ecológica de Material Icons.
                  size: 72.0, // Define el tamaño del ícono en píxeles lógicos.
                  color: _colorPrincipalVerde, // Colorea el ícono con el verde principal.
                ), // Cierra el widget Icon.
                const SizedBox( // Agrega un espacio vertical entre el ícono y el título.
                  height: 16.0, // Establece una separación vertical de 16 píxeles lógicos.
                ), // Cierra el primer SizedBox.
                const Text( // Muestra el encabezado de bienvenida del formulario.
                  'AgroInsumos', // Texto principal de identificación de la aplicación.
                  textAlign: TextAlign.center, // Centra el texto horizontalmente.
                  style: TextStyle( // Define el estilo tipográfico del encabezado.
                    fontSize: 24.0, // Establece el tamaño de fuente en 24 puntos.
                    fontWeight: FontWeight.bold, // Aplica grosor negrita al texto.
                    color: _colorPrincipalVerde, // Usa el color verde principal para el texto.
                  ), // Cierra el TextStyle del encabezado.
                ), // Cierra el widget Text del encabezado.
                const SizedBox( // Agrega un espacio vertical entre el título y el subtítulo.
                  height: 8.0, // Establece una separación vertical de 8 píxeles lógicos.
                ), // Cierra el segundo SizedBox.
                const Text( // Muestra una breve instrucción para el usuario.
                  'Ingrese sus credenciales para continuar', // Texto informativo del inicio de sesión.
                  textAlign: TextAlign.center, // Centra el texto instructivo horizontalmente.
                  style: TextStyle( // Define el estilo tipográfico del subtítulo.
                    fontSize: 14.0, // Establece el tamaño de fuente en 14 puntos.
                    color: Colors.black54, // Aplica un tono gris oscuro para contraste suave.
                  ), // Cierra el TextStyle del subtítulo.
                ), // Cierra el widget Text del subtítulo.
                const SizedBox( // Agrega un espacio vertical antes del campo de usuario.
                  height: 32.0, // Establece una separación vertical de 32 píxeles lógicos.
                ), // Cierra el tercer SizedBox.
                TextField( // Campo de entrada de texto para el nombre de usuario.
                  controller: ctrlUsuario, // Vincula el campo con el controlador de usuario.
                  textInputAction: TextInputAction.next, // Configura la tecla de acción del teclado para avanzar al siguiente campo.
                  decoration: InputDecoration( // Define la apariencia y bordes del campo de usuario.
                    labelText: 'Usuario', // Etiqueta flotante del campo de usuario.
                    hintText: 'Ingrese su usuario', // Texto de ayuda dentro del campo cuando está vacío.
                    prefixIcon: const Icon( // Ícono ubicado al inicio del campo de usuario.
                      Icons.person_outline, // Ícono de persona con contorno de Material Icons.
                    ), // Cierra el widget Icon del campo de usuario.
                    border: OutlineInputBorder( // Configura el borde estándar del campo de texto.
                      borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                    ), // Cierra el OutlineInputBorder estándar del usuario.
                    focusedBorder: OutlineInputBorder( // Configura el borde cuando el campo tiene el foco activo.
                      borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
                      borderSide: const BorderSide( // Define el color y grosor de la línea del borde enfocado.
                        color: _colorPrincipalVerde, // Resalta el borde con el color verde principal.
                        width: 2.0, // Establece un grosor de 2 píxeles lógicos.
                      ), // Cierra el BorderSide del campo de usuario.
                    ), // Cierra el OutlineInputBorder enfocado del usuario.
                  ), // Cierra la decoración del campo de usuario.
                ), // Cierra el TextField de usuario.
                const SizedBox( // Agrega un espacio vertical entre ambos campos de texto.
                  height: 16.0, // Establece una separación vertical de 16 píxeles lógicos.
                ), // Cierra el cuarto SizedBox.
                TextField( // Campo de entrada de texto para la contraseña.
                  controller: ctrlClave, // Vincula el campo con el controlador de contraseña.
                  obscureText: true, // Oculta los caracteres escritos para proteger la contraseña.
                  textInputAction: TextInputAction.done, // Configura la tecla de acción del teclado para finalizar.
                  onSubmitted: (_) => _validarCredenciales(), // Ejecuta la validación al presionar enviar en el teclado.
                  decoration: InputDecoration( // Define la apariencia y bordes del campo de contraseña.
                    labelText: 'Contraseña', // Etiqueta flotante del campo de contraseña.
                    hintText: 'Ingrese su contraseña', // Texto de ayuda dentro del campo cuando está vacío.
                    prefixIcon: const Icon( // Ícono ubicado al inicio del campo de contraseña.
                      Icons.lock_outline, // Ícono de candado con contorno de Material Icons.
                    ), // Cierra el widget Icon del campo de contraseña.
                    border: OutlineInputBorder( // Configura el borde estándar del campo de contraseña.
                      borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                    ), // Cierra el OutlineInputBorder estándar de contraseña.
                    focusedBorder: OutlineInputBorder( // Configura el borde cuando el campo de contraseña tiene el foco.
                      borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
                      borderSide: const BorderSide( // Define el color y grosor de la línea del borde enfocado.
                        color: _colorPrincipalVerde, // Resalta el borde con el color verde principal.
                        width: 2.0, // Establece un grosor de 2 píxeles lógicos.
                      ), // Cierra el BorderSide del campo de contraseña.
                    ), // Cierra el OutlineInputBorder enfocado de contraseña.
                  ), // Cierra la decoración del campo de contraseña.
                ), // Cierra el TextField de contraseña.
                const SizedBox( // Agrega un espacio vertical antes del botón de ingreso.
                  height: 24.0, // Establece una separación vertical de 24 píxeles lógicos.
                ), // Cierra el quinto SizedBox.
                SizedBox( // Contenedor que garantiza el ancho completo y altura cómoda del botón.
                  width: double.infinity, // Expande el botón al 100 % del ancho disponible.
                  height: 50.0, // Define una altura fija y accesible de 50 píxeles lógicos.
                  child: ElevatedButton( // Botón principal elevado para enviar el formulario de acceso.
                    onPressed: _validarCredenciales, // Asigna el método de validación al evento de pulsación.
                    style: ElevatedButton.styleFrom( // Configura los estilos visuales del botón elevado.
                      backgroundColor: _colorPrincipalVerde, // Aplica el color verde principal al fondo del botón.
                      foregroundColor: Colors.white, // Aplica el color blanco al texto del botón.
                      shape: RoundedRectangleBorder( // Define la forma rectangular con esquinas redondeadas del botón.
                        borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                      ), // Cierra el RoundedRectangleBorder del botón.
                    ), // Cierra la configuración de estilo de ElevatedButton.
                    child: const Text( // Define el texto mostrado dentro del botón.
                      'Ingresar', // Etiqueta exacta solicitada para el botón de acceso.
                      style: TextStyle( // Configura el estilo tipográfico del texto del botón.
                        fontSize: 16.0, // Establece el tamaño de fuente en 16 puntos.
                        fontWeight: FontWeight.bold, // Aplica negrita para mayor legibilidad.
                      ), // Cierra el TextStyle del botón.
                    ), // Cierra el widget Text del botón.
                  ), // Cierra el widget ElevatedButton.
                ), // Cierra el widget SizedBox del botón.
              ], // Cierra la lista de widgets hijos de Column.
            ), // Cierra el widget Column.
          ), // Cierra el widget SingleChildScrollView.
        ), // Cierra el widget Center.
      ), // Cierra el widget SafeArea.
    ); // Cierra el widget Scaffold.
  } // Cierra el método build.
} // Cierra la clase _LoginScreenState.
