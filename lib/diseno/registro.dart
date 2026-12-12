import 'package:flutter/material.dart'; // Importa los widgets y utilidades de Material Design de Flutter.

const Color _colorPrincipalVerde = Color(0xFF287A4C); // Define la constante del color principal verde #287A4C.
const Color _colorFondoResultado = Color(0xFFEAF5EE); // Define el color verde claro para el fondo del contenedor de resultados.

class RegistroScreen extends StatefulWidget { // Declara la pantalla de registro de cliente como StatefulWidget.
  final String usuario; // Almacena el nombre del usuario autenticado recibido desde LoginScreen.

  const RegistroScreen({ // Constructor constante de la pantalla RegistroScreen.
    super.key, // Pasa la clave opcional al constructor de la clase padre StatefulWidget.
    required this.usuario, // Exige el parámetro usuario al instanciar RegistroScreen.
  }); // Cierra el constructor de RegistroScreen.

  @override // Indica que este método sobrescribe createState de StatefulWidget.
  State<RegistroScreen> createState() => _RegistroScreenState(); // Crea y retorna la instancia del estado de RegistroScreen.
} // Cierra la declaración de la clase RegistroScreen.

class _RegistroScreenState extends State<RegistroScreen> { // Declara la clase privada de estado para RegistroScreen.
  final TextEditingController ctrlNombre = TextEditingController(); // Controlador independiente para el campo de nombre completo.
  final TextEditingController ctrlCedula = TextEditingController(); // Controlador independiente para el campo de cédula.
  final TextEditingController ctrlCiudad = TextEditingController(); // Controlador independiente para el campo de ciudad.
  String datos = ''; // Variable de estado inicialmente vacía que almacena el resumen de los datos ingresados.

  @override // Indica que este método sobrescribe dispose de State.
  void dispose() { // Método del ciclo de vida para liberar recursos al cerrar la pantalla.
    ctrlNombre.dispose(); // Libera la memoria ocupada por el controlador de nombre completo.
    ctrlCedula.dispose(); // Libera la memoria ocupada por el controlador de cédula.
    ctrlCiudad.dispose(); // Libera la memoria ocupada por el controlador de ciudad.
    super.dispose(); // Invoca el método dispose de la clase padre State.
  } // Cierra el método dispose.

  @override // Indica que este método sobrescribe build de State.
  Widget build(BuildContext context) { // Construye y retorna la interfaz gráfica de la pantalla de Registro.
    return Scaffold( // Retorna la estructura visual principal de la pantalla.
      backgroundColor: Colors.white, // Establece el color de fondo blanco para la pantalla.
      appBar: AppBar( // Configura la barra superior de navegación.
        backgroundColor: _colorPrincipalVerde, // Aplica el color verde principal al fondo del AppBar.
        foregroundColor: Colors.white, // Aplica el color blanco al texto e íconos del AppBar.
        centerTitle: true, // Centra el título dentro de la barra superior.
        title: const Text( // Define el widget de texto del título del AppBar.
          'Registro de Cliente', // Título exacto solicitado para la pantalla de registro.
        ), // Cierra el widget Text del título.
      ), // Cierra la configuración de AppBar.
      body: SafeArea( // Protege el contenido contra áreas reservadas del sistema.
        child: SingleChildScrollView( // Permite desplazar el formulario para evitar desbordamientos al abrir el teclado.
          padding: const EdgeInsets.all(24.0), // Aplica un relleno uniforme alrededor del contenido del formulario.
          child: Column( // Organiza los elementos del formulario y resultados en una columna vertical.
            crossAxisAlignment: CrossAxisAlignment.stretch, // Extiende los elementos hijos al ancho completo disponible.
            children: <Widget>[ // Lista de widgets hijos que conforman la pantalla de registro.
              Text( // Muestra el saludo personalizado con el usuario autenticado.
                'Bienvenido, ${widget.usuario}', // Interpola el nombre del usuario recibido en RegistroScreen.
                style: const TextStyle( // Define el estilo tipográfico del saludo personalizado.
                  fontSize: 20.0, // Establece el tamaño de fuente en 20 puntos.
                  fontWeight: FontWeight.bold, // Aplica grosor negrita al texto del saludo.
                  color: _colorPrincipalVerde, // Aplica el color verde principal al saludo.
                ), // Cierra el TextStyle del saludo.
              ), // Cierra el widget Text del saludo.
              const SizedBox( // Agrega un espacio vertical debajo del saludo.
                height: 24.0, // Establece una separación vertical de 24 píxeles lógicos.
              ), // Cierra el primer SizedBox.
              TextField( // Campo de entrada de texto para el nombre completo del cliente.
                controller: ctrlNombre, // Vincula el campo con el controlador ctrlNombre.
                textInputAction: TextInputAction.next, // Configura la tecla del teclado para avanzar al siguiente campo.
                decoration: InputDecoration( // Define la apariencia y bordes del campo de nombre completo.
                  labelText: 'Nombre completo', // Etiqueta exacta solicitada para el campo de nombre.
                  hintText: 'Ingrese el nombre completo', // Texto de ayuda dentro del campo cuando está vacío.
                  prefixIcon: const Icon( // Ícono ubicado al inicio del campo de nombre completo.
                    Icons.person_outline, // Selecciona el ícono de persona con contorno de Material Icons.
                  ), // Cierra el widget Icon del campo de nombre.
                  border: OutlineInputBorder( // Configura el borde estándar del campo de nombre.
                    borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                  ), // Cierra el OutlineInputBorder estándar del nombre.
                  focusedBorder: OutlineInputBorder( // Configura el borde cuando el campo de nombre tiene foco.
                    borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
                    borderSide: const BorderSide( // Define el color y grosor del borde enfocado.
                      color: _colorPrincipalVerde, // Resalta el borde con el color verde principal.
                      width: 2.0, // Establece un grosor de 2 píxeles lógicos.
                    ), // Cierra el BorderSide del campo de nombre.
                  ), // Cierra el OutlineInputBorder enfocado del nombre.
                ), // Cierra la decoración del campo de nombre completo.
              ), // Cierra el TextField de nombre completo.
              const SizedBox( // Agrega un espacio vertical entre nombre completo y cédula.
                height: 16.0, // Establece una separación vertical de 16 píxeles lógicos.
              ), // Cierra el segundo SizedBox.
              TextField( // Campo de entrada de texto para la cédula del cliente.
                controller: ctrlCedula, // Vincula el campo con el controlador ctrlCedula manteniendo el valor como String.
                keyboardType: TextInputType.number, // Activa el teclado numérico sin convertir el texto a entero para conservar ceros iniciales.
                textInputAction: TextInputAction.next, // Configura la tecla del teclado para avanzar al campo de ciudad.
                decoration: InputDecoration( // Define la apariencia y bordes del campo de cédula.
                  labelText: 'Cédula', // Etiqueta exacta solicitada para el campo de cédula.
                  hintText: 'Ingrese el número de cédula', // Texto de ayuda dentro del campo cuando está vacío.
                  prefixIcon: const Icon( // Ícono ubicado al inicio del campo de cédula.
                    Icons.badge_outlined, // Selecciona el ícono de credencial con contorno de Material Icons.
                  ), // Cierra el widget Icon del campo de cédula.
                  border: OutlineInputBorder( // Configura el borde estándar del campo de cédula.
                    borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                  ), // Cierra el OutlineInputBorder estándar de la cédula.
                  focusedBorder: OutlineInputBorder( // Configura el borde cuando el campo de cédula tiene foco.
                    borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
                    borderSide: const BorderSide( // Define el color y grosor del borde enfocado.
                      color: _colorPrincipalVerde, // Resalta el borde con el color verde principal.
                      width: 2.0, // Establece un grosor de 2 píxeles lógicos.
                    ), // Cierra el BorderSide del campo de cédula.
                  ), // Cierra el OutlineInputBorder enfocado de la cédula.
                ), // Cierra la decoración del campo de cédula.
              ), // Cierra el TextField de cédula.
              const SizedBox( // Agrega un espacio vertical entre cédula y ciudad.
                height: 16.0, // Establece una separación vertical de 16 píxeles lógicos.
              ), // Cierra el tercer SizedBox.
              TextField( // Campo de entrada de texto para la ciudad del cliente.
                controller: ctrlCiudad, // Vincula el campo con el controlador ctrlCiudad.
                textInputAction: TextInputAction.done, // Configura la tecla del teclado para finalizar la escritura.
                decoration: InputDecoration( // Define la apariencia y bordes del campo de ciudad.
                  labelText: 'Ciudad', // Etiqueta exacta solicitada para el campo de ciudad.
                  hintText: 'Ingrese la ciudad', // Texto de ayuda dentro del campo cuando está vacío.
                  prefixIcon: const Icon( // Ícono ubicado al inicio del campo de ciudad.
                    Icons.location_city_outlined, // Selecciona el ícono de ciudad con contorno de Material Icons.
                  ), // Cierra el widget Icon del campo de ciudad.
                  border: OutlineInputBorder( // Configura el borde estándar del campo de ciudad.
                    borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                  ), // Cierra el OutlineInputBorder estándar de la ciudad.
                  focusedBorder: OutlineInputBorder( // Configura el borde cuando el campo de ciudad tiene foco.
                    borderRadius: BorderRadius.circular(12.0), // Mantiene las esquinas redondeadas al enfocar.
                    borderSide: const BorderSide( // Define el color y grosor del borde enfocado.
                      color: _colorPrincipalVerde, // Resalta el borde con el color verde principal.
                      width: 2.0, // Establece un grosor de 2 píxeles lógicos.
                    ), // Cierra el BorderSide del campo de ciudad.
                  ), // Cierra el OutlineInputBorder enfocado de la ciudad.
                ), // Cierra la decoración del campo de ciudad.
              ), // Cierra el TextField de ciudad.
              const SizedBox( // Agrega un espacio vertical antes del botón Mostrar datos.
                height: 24.0, // Establece una separación vertical de 24 píxeles lógicos.
              ), // Cierra el cuarto SizedBox.
              SizedBox( // Contenedor que asegura el ancho completo y la altura cómoda del botón.
                width: double.infinity, // Expande el botón al 100 % del ancho disponible.
                height: 50.0, // Define una altura fija de 50 píxeles lógicos.
                child: ElevatedButton( // Botón principal elevado para mostrar los datos ingresados.
                  onPressed: () { // Callback ejecutado al presionar el botón Mostrar datos.
                    final String nombre = ctrlNombre.text; // Lee el texto ingresado en el controlador ctrlNombre.
                    final String cedula = ctrlCedula.text; // Lee el texto de ctrlCedula como String para preservar ceros iniciales.
                    final String ciudad = ctrlCiudad.text; // Lee el texto ingresado en el controlador ctrlCiudad.
                    setState(() { // Notifica a Flutter que el estado cambió para reconstruir la interfaz.
                      datos = 'Nombre: $nombre\nCédula: $cedula\nCiudad: $ciudad'; // Actualiza la variable datos con el formato requerido.
                    }); // Cierra la llamada al callback de setState.
                  }, // Cierra el callback onPressed del botón.
                  style: ElevatedButton.styleFrom( // Configura los estilos visuales del botón elevado.
                    backgroundColor: _colorPrincipalVerde, // Aplica el color verde principal al fondo del botón.
                    foregroundColor: Colors.white, // Aplica el color blanco al texto del botón.
                    shape: RoundedRectangleBorder( // Define la forma rectangular con bordes redondeados del botón.
                      borderRadius: BorderRadius.circular(12.0), // Aplica esquinas redondeadas de radio 12.
                    ), // Cierra el RoundedRectangleBorder del botón.
                  ), // Cierra la configuración de estilo de ElevatedButton.
                  child: const Text( // Define el texto mostrado dentro del botón.
                    'Mostrar datos', // Etiqueta exacta solicitada para el botón.
                    style: TextStyle( // Configura el estilo tipográfico del texto del botón.
                      fontSize: 16.0, // Establece el tamaño de fuente en 16 puntos.
                      fontWeight: FontWeight.bold, // Aplica negrita para mayor legibilidad.
                    ), // Cierra el TextStyle del botón.
                  ), // Cierra el widget Text del botón.
                ), // Cierra el widget ElevatedButton.
              ), // Cierra el widget SizedBox del botón.
              if (datos.isNotEmpty) ...<Widget>[ // Renderiza el bloque de resultados únicamente después de presionar el botón.
                const SizedBox( // Agrega una separación vertical entre el botón y el contenedor de resultados.
                  height: 24.0, // Establece una separación vertical de 24 píxeles lógicos.
                ), // Cierra el quinto SizedBox.
                Container( // Contenedor visual que muestra el resumen de los datos registrados.
                  padding: const EdgeInsets.all(16.0), // Aplica relleno interno uniforme dentro del contenedor.
                  decoration: BoxDecoration( // Configura el fondo, borde y redondeo del contenedor de resultados.
                    color: _colorFondoResultado, // Aplica el color de fondo verde claro al contenedor.
                    borderRadius: BorderRadius.circular(12.0), // Redondea las esquinas del contenedor con radio 12.
                    border: Border.all( // Configura el borde verde alrededor del contenedor.
                      color: _colorPrincipalVerde, // Aplica el color verde principal al borde.
                      width: 1.5, // Define un grosor de borde de 1.5 píxeles lógicos.
                    ), // Cierra la definición de Border.all.
                  ), // Cierra la configuración de BoxDecoration.
                  child: Column( // Organiza el encabezado y el detalle de los datos verticalmente.
                    crossAxisAlignment: CrossAxisAlignment.start, // Alinea el texto del contenedor hacia la izquierda.
                    children: <Widget>[ // Lista de widgets hijos dentro del contenedor de resultados.
                      const Text( // Muestra el encabezado fijo del cuadro de resultados.
                        'DATOS REGISTRADOS', // Texto exacto del encabezado solicitado.
                        style: TextStyle( // Define el estilo tipográfico del encabezado.
                          fontSize: 16.0, // Establece el tamaño de fuente en 16 puntos.
                          fontWeight: FontWeight.bold, // Aplica negrita para resaltar el encabezado.
                          color: _colorPrincipalVerde, // Aplica el color verde principal al encabezado.
                        ), // Cierra el TextStyle del encabezado.
                      ), // Cierra el widget Text del encabezado.
                      const SizedBox( // Agrega un espacio vertical entre el encabezado y los datos.
                        height: 8.0, // Establece una separación vertical de 8 píxeles lógicos.
                      ), // Cierra el sexto SizedBox.
                      Text( // Muestra el contenido dinámico almacenado en la variable datos.
                        datos, // Cadena con Nombre, Cédula y Ciudad actualizada mediante setState.
                        style: const TextStyle( // Define el estilo tipográfico del resumen de datos.
                          fontSize: 15.0, // Establece el tamaño de fuente en 15 puntos.
                          height: 1.5, // Ajusta el interlineado para facilitar la lectura de cada línea.
                          color: Colors.black87, // Aplica un color oscuro legible sobre el fondo verde claro.
                        ), // Cierra el TextStyle del contenido de datos.
                      ), // Cierra el widget Text del contenido de datos.
                    ], // Cierra la lista de hijos de Column del contenedor.
                  ), // Cierra el widget Column del contenedor.
                ), // Cierra el widget Container de resultados.
              ], // Cierra el bloque condicional de despliegue de resultados.
            ], // Cierra la lista de hijos de la columna principal.
          ), // Cierra el widget Column principal.
        ), // Cierra el widget SingleChildScrollView.
      ), // Cierra el widget SafeArea.
    ); // Cierra el widget Scaffold.
  } // Cierra el método build.
} // Cierra la clase _RegistroScreenState.
