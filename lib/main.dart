
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

// PALETA DE COLORES

const petroleo = Color(0xFF123C43);
const verde = Color(0xFF17635F);
const aqua = Color(0xFF57B9AD);
const morado = Color(0xFF55416F);
const marfil = Color(0xFFE8DCC4);
const coral = Color(0xFFD66A5E);
const ambar = Color(0xFFD5A64A);
const fondo = Color(0xFFEBE3D7);
const crema = Color(0xFFF8F3ED);

// CONFIGURACIÓN DE LA APLICACIÓN

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laboratorio Escénico David Insua',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: fondo,
        colorScheme: ColorScheme.fromSeed(
          seedColor: petroleo,
        ),
      ),
      home: const Inicio(),
    );
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});
  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  int pagina = 0;
  int seleccion = 0;
  int hoja = 0;
  String filtro = "Todos";
  String consulta = "";
  DateTimeRange? fechas;
  bool avisos = false;
  final formulario = GlobalKey<FormState>();
  String? taller;
  final buscar = TextEditingController();
  final incidencias = <List<String>>[
    ["INC-024", "Problemas de inscripción", "30/11/2026", "En curso"],
    ["INC-023", "Página congelada", "29/11/2026", "Pendiente"],
    ["INC-022", "Error de conexión", "28/11/2026", "Resuelta"],
    ["INC-021", "Error en la reproducción de video", "28/11/2026", "Resuelta"],
  ];
  void ir(int p) => setState(() => pagina = p);
  @override
  void dispose() { buscar.dispose(); super.dispose(); }

  // MENSAJES DEMOSTRATIVOS

  void mensaje(BuildContext context, String texto) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: petroleo,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // PLAYFAIR DISPLAY
  // Títulos y números destacados

  TextStyle titulo(
    double size, {
    Color color = petroleo,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w400,
      height: 1.1,
    );
  }

  // MANROPE
  // Descripciones y textos generales

  TextStyle textoNormal(
    double size, {
    Color color = petroleo,
    FontWeight peso = FontWeight.w400,
    double altura = 1.4,
  }) {
    return GoogleFonts.manrope(
      fontSize: size,
      color: color,
      fontWeight: peso,
      height: altura,
    );
  }

  // INTER
  // Botones, menú y etiquetas

  TextStyle textoInter(
    double size, {
    Color color = petroleo,
    FontWeight peso = FontWeight.w600,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      color: color,
      fontWeight: peso,
    );
  }

  // BOTONES GENERALES

  Widget boton(
    BuildContext context,
    String texto, {
    double radio = 8,
    IconData? icono,
  }) {
    return ElevatedButton(
      onPressed: () { if (texto == "Inscribirse" || texto == "Nueva incidencia") { ir(1); } else { mensaje(context, texto); } },
      style: ElevatedButton.styleFrom(
        backgroundColor: coral,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radio),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icono != null) ...[
            Icon(icono, size: 24),
            const SizedBox(width: 10),
          ],
          Text(
            texto,
            style: textoInter(
              14,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

 
  // OPCIONES DEL MENÚ

  Widget menu(
    BuildContext context,
    IconData icono,
    String texto,
    bool activo,
  ) {
    return TextButton(
      onPressed: () => ir(["INICIO", "REGISTRO", "LISTADO", "SEGUIMIENTO"].indexOf(texto)),
      style: TextButton.styleFrom(
        foregroundColor:
            activo ? petroleo : Colors.white,
        backgroundColor:
            activo ? marfil : Colors.transparent,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icono,
            size: 24,
          ),
          const SizedBox(width: 6),
          Text(
            texto,
            maxLines: 1,
            softWrap: false,
            style: textoInter(
              14,
              color: activo ? petroleo : Colors.white,
            ),
          ),
        ],
      ),
    );
  }


  // MENÚ SUPERIOR

  Widget encabezado(BuildContext context) {
    return SizedBox(
      width: 1440,
      height: 124,
      child: ColoredBox(
        color: petroleo,
        child: Stack(
          children: [
            // LOGOTIPO ORIGINAL
            // Tipografía Cinzel Decorative

            Positioned(
              left: 45,
              top: 28,
              width: 266,
              height: 70,
              child: Image.asset(
                'assets/logo.png',
                fit: BoxFit.contain,
              ),
            ),

            const Positioned(
              left: 342,
              top: 28,
              width: 1,
              height: 70,
              child: ColoredBox(color: marfil),
            ),

            Positioned(
              left: 419,
              top: 37,
              width: 110,
              height: 50,
              child: menu(
                context,
                Icons.home,
                'INICIO',
                pagina == 0,
              ),
            ),

            Positioned(
              left: 572,
              top: 37,
              width: 130,
              height: 50,
              child: menu(
                context,
                Icons.assignment_outlined,
                'REGISTRO',
                pagina == 1,
              ),
            ),

            Positioned(
              left: 744,
              top: 37,
              width: 125,
              height: 50,
              child: menu(
                context,
                Icons.format_list_bulleted,
                'LISTADO',
                pagina == 2,
              ),
            ),

            Positioned(
              left: 912,
              top: 37,
              width: 164,
              height: 50,
              child: menu(
                context,
                Icons.monitor_heart_outlined,
                'SEGUIMIENTO',
                pagina == 3,
              ),
            ),

            // BUSCADOR

            Positioned(
              left: 1101,
              top: 43,
              width: 133,
              height: 40,
              child: TextField(
                style: textoNormal(12),
                decoration: InputDecoration(
                  hintText: 'Buscar...',
                  hintStyle: textoNormal(
                    12,
                    color: Colors.grey,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 18,
                  ),
                  prefixIconConstraints:
                      const BoxConstraints(
                    minWidth: 28,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (texto) {
                  setState(() { consulta = texto; buscar.text = texto; hoja = 0; pagina = 2; });
                },
              ),
            ),

            Positioned(
              left: 1252,
              top: 43,
              width: 161,
              height: 40,
              child: boton(context, 'Inscribirse'),
            ),
          ],
        ),
      ),
    );
  }

  // CENTRO DE AYUDA

  Widget centroAyuda(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          top: 0,
          width: 566,
          height: 202,
          child: Container(
            decoration: BoxDecoration(
              color: petroleo,
              borderRadius: BorderRadius.circular(50),
            ),
          ),
        ),

        Positioned(
          left: 120,
          top: 0,
          width: 446,
          height: 230,
          child: Container(
            decoration: BoxDecoration(
              color: petroleo,
              borderRadius: BorderRadius.circular(50),
            ),
          ),
        ),

        Positioned(
          left: 23,
          top: 65,
          child: Transform.rotate(
            angle: -0.16,
            child: const Icon(
              Icons.movie_creation_outlined,
              size: 90,
              color: marfil,
            ),
          ),
        ),

        Positioned(
          left: 143,
          top: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: aqua,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'CENTRO DE AYUDA',
              style: textoInter(12),
            ),
          ),
        ),

        Positioned(
          left: 125,
          top: 51,
          child: Text(
            '¿Necesitas asistencia?',
            style: titulo(36, color: marfil),
          ),
        ),

        Positioned(
          left: 143,
          top: 103,
          width: 390,
          child: Text(
            'Estamos aquí para ayudarte. Registra tu problema y\n'
            'nuestro equipo lo atenderá.',
            style: textoNormal(
              15,
              color: crema,
              altura: 1.6,
            ),
          ),
        ),

        Positioned(
          left: 143,
          top: 174,
          width: 200,
          height: 40,
          child: boton(
            context,
            'Nueva incidencia',
            radio: 30,
            icono: Icons.add,
          ),
        ),
      ],
    );
  }

  // FOTOGRAFÍA DEL ESCENARIO

  Widget fotografia() {
    return Stack(
      children: [
        const Positioned(
          left: 0,
          top: 259,
          width: 120,
          height: 71,
          child: ColoredBox(color: morado),
        ),

        Positioned(
          left: 23,
          top: 23,
          width: 375,
          height: 350,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ambar,
                width: 3,
              ),
            ),
          ),
        ),

        Positioned(
          left: 94,
          top: 5,
          width: 708,
          height: 396,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(210),
            ),
            child: Image.asset(
              'assets/escenario.png',
              fit: BoxFit.cover,
            ),
          ),
        ),

        const Positioned(
          left: 99,
          bottom: 0,
          width: 119,
          height: 71,
          child: ColoredBox(color: verde),
        ),

        const Positioned(
          right: 0,
          top: 0,
          width: 81,
          height: 126,
          child: ColoredBox(color: morado),
        ),

        const Positioned(
          right: 0,
          top: 126,
          width: 81,
          height: 124,
          child: ColoredBox(color: petroleo),
        ),

        Positioned(
          right: -110,
          top: 169,
          width: 192,
          height: 192,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ambar,
                width: 3,
              ),
            ),
          ),
        ),

        const Positioned(
          right: 81,
          bottom: 0,
          width: 81,
          height: 151,
          child: ColoredBox(color: aqua),
        ),

        const Positioned(
          right: 0,
          bottom: 76,
          width: 81,
          height: 75,
          child: ColoredBox(color: marfil),
        ),

        const Positioned(
          right: 0,
          bottom: 0,
          width: 81,
          height: 76,
          child: ColoredBox(color: coral),
        ),
      ],
    );
  }

  // TARJETAS DE ESTADÍSTICAS

  Widget estadistica(
    IconData icono,
    String numero,
    String texto,
    Color color,
    Color fondoIcono,
  ) {
    return Container(
      width: 184,
      height: 114,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: crema,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  fondoIcono,
                  fondoIcono.withValues(alpha: 0.65),
                ],
              ),
            ),
            child: Icon(
              icono,
              size: 40,
              color: color,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  numero,
                  style: titulo(34),
                ),

                const SizedBox(height: 8),

                Text(
                  texto,
                  style: textoNormal(
                    12,
                    color: const Color(0xFF85817B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TARJETAS DE ACCESO RÁPIDO

  Widget acceso(
    BuildContext context,
    IconData icono,
    String nombre,
    String descripcion,
    String accion,
    Color color,
    Color colorTexto,
  ) {
    return Container(
      width: 186,
      height: 168,
      padding: const EdgeInsets.fromLTRB(
        12,
        16,
        12,
        4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        children: [
          Icon(
            icono,
            size: 39,
            color: colorTexto,
          ),

          const SizedBox(height: 9),

          Text(
            nombre,
            style: textoNormal(
              16,
              color: colorTexto,
              peso: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            descripcion,
            style: textoNormal(
              11,
              color: colorTexto.withValues(alpha: 0.8),
              altura: 1.3,
            ),
            textAlign: TextAlign.center,
          ),

          const Spacer(),

          TextButton(
            onPressed: () { if (nombre == "Centro de ayuda") { ir(1); } else { mensaje(context, nombre); } },
            style: TextButton.styleFrom(
              foregroundColor: colorTexto,
              padding: EdgeInsets.zero,
            ),
            child: Text(
              '$accion  →',
              style: textoInter(
                12,
                color: colorTexto,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ETIQUETAS DE ESTADO

  Widget estado(
    String texto,
    Color color,
    Color colorTexto,
  ) {
    return Container(
      width: 81,
      height: 23,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: textoInter(
          12,
          color: colorTexto,
        ),
      ),
    );
  }

  // FILAS DEL LISTADO

  Widget fila(
    String codigo,
    String descripcion,
    String situacion,
    String fecha,
    Color color,
    Color colorEstado,
  ) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFDDD5C9),
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.circle,
            size: 10,
            color: color,
          ),

          const SizedBox(width: 16),

          SizedBox(
            width: 125,
            child: Text(
              codigo,
              style: textoInter(14),
            ),
          ),

          Expanded(
            child: Text(
              descripcion,
              style: textoNormal(
                12,
                peso: FontWeight.w500,
              ),
            ),
          ),

          estado(
            situacion,
            colorEstado,
            color,
          ),

          const SizedBox(width: 34),

          SizedBox(
            width: 134,
            child: Text(
              fecha,
              style: textoNormal(
                12,
                color: const Color(0xFF77736E),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LISTADO DE INCIDENCIAS RECIENTES

  Widget listadoReciente() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: crema,
        child: Column(
          children: [
            fila(
              'INC-024',
              'Problema de inscripción',
              'En curso',
              '30/11/2026',
              morado,
              const Color(0xFFDCD0DE),
            ),

            fila(
              'INC-023',
              'Página congelada',
              'Registrada',
              '29/11/2026',
              const Color(0xFF94703C),
              const Color(0xFFEED4A5),
            ),

            fila(
              'INC-022',
              'Error de conexión',
              'Resuelta',
              '28/11/2026',
              verde,
              const Color(0xFFB5D9CF),
            ),
          ],
        ),
      ),
    );
  }

  // DECORACIÓN INFERIOR DERECHA

  Widget decoracionFinal() {
    return Stack(
      children: [
        Positioned(
          left: 47,
          top: 30,
          width: 200,
          height: 200,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ambar,
                width: 3,
              ),
            ),
          ),
        ),

        Positioned(
          right: 0,
          top: 0,
          width: 18,
          height: 80,
          child: Container(
            decoration: BoxDecoration(
              color: morado.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        Positioned(
          right: 0,
          top: 30,
          width: 127,
          height: 60,
          child: Container(
            decoration: BoxDecoration(
              color: petroleo,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),

        Positioned(
          left: 0,
          bottom: 0,
          width: 130,
          height: 25,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
              gradient: const LinearGradient(
                colors: [ambar, coral],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // DISEÑO PRINCIPAL DE 1440 X 900 PX

  Widget pantalla(BuildContext context) {
    return SizedBox(
      width: 1440,
      height: 900,
      child: ColoredBox(
        color: fondo,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            // ENCABEZADO

            Positioned(
              left: 0,
              top: 0,
              child: encabezado(context),
            ),

            // BIENVENIDA

            Positioned(
              left: 100,
              top: 174,
              child: Text(
                '¡Bienvenido!',
                style: titulo(66),
              ),
            ),

            Positioned(
              left: 110,
              top: 251,
              width: 480,
              child: Text(
                'Gestiona tus solicitudes y mantente\n'
                'al día con el soporte informático.',
                style: textoNormal(20),
              ),
            ),

            // CENTRO DE AYUDA

            Positioned(
              left: 26,
              top: 328,
              width: 566,
              height: 230,
              child: centroAyuda(context),
            ),

            // FOTOGRAFÍA

            Positioned(
              left: 638,
              top: 119,
              width: 802,
              height: 401,
              child: fotografia(),
            ),

            // ESTADÍSTICAS

            Positioned(
              left: 26,
              top: 585,
              child: estadistica(
                Icons.assignment,
                '12',
                'Registradas',
                petroleo,
                aqua,
              ),
            ),

            Positioned(
              left: 230,
              top: 585,
              child: estadistica(
                Icons.access_time_filled,
                '04',
                'En curso',
                morado,
                const Color(0xFFD4C4DA),
              ),
            ),

            Positioned(
              left: 434,
              top: 585,
              child: estadistica(
                Icons.check_circle,
                '08',
                'Resueltas',
                verde,
                const Color(0xFFC0DAD5),
              ),
            ),

            // TÍTULO DE ACCESOS RÁPIDOS

            Positioned(
              left: 598,
              top: 530,
              child: Text(
                'Accesos rápidos',
                style: titulo(34),
              ),
            ),

            const Positioned(
              left: 850,
              right: 26,
              top: 556,
              height: 1.5,
              child: ColoredBox(color: petroleo),
            ),

            // TARJETA NOSOTROS

            Positioned(
              left: 637,
              top: 584,
              child: acceso(
                context,
                Icons.movie_creation_outlined,
                'Nosotros',
                'Conoce nuestro equipo y\ncompromiso.',
                'Conócenos',
                const Color(0xFFC7DCD8),
                verde,
              ),
            ),

            // TARJETA FORMACIÓN

            Positioned(
              left: 834,
              top: 584,
              child: acceso(
                context,
                Icons.school_outlined,
                'Formación',
                'Aprende un poco más de\nnuestra metodología.',
                'Ver recurso',
                const Color(0xFFD9CFDE),
                morado,
              ),
            ),

            // TARJETA ACTIVIDADES

            Positioned(
              left: 1031,
              top: 584,
              child: acceso(
                context,
                Icons.theater_comedy_outlined,
                'Actividades',
                'Participa en encuentros y\ntalleres.',
                'Ver actividades',
                const Color(0xFFF1D4AD),
                const Color(0xFF79562C),
              ),
            ),

            // TARJETA CENTRO DE AYUDA

            Positioned(
              left: 1228,
              top: 584,
              child: acceso(
                context,
                Icons.help,
                'Centro de ayuda',
                'Encuentra respuestas y\nasistencia.',
                'Solicitar ayuda',
                const Color(0xFFEAC0B5),
                const Color(0xFF79504B),
              ),
            ),

            // INCIDENCIAS RECIENTES

            Positioned(
              left: 20,
              top: 741,
              child: Text(
                'Incidencias recientes',
                style: titulo(27),
              ),
            ),

            const Positioned(
              left: 290,
              right: 106,
              top: 761,
              height: 1.5,
              child: ColoredBox(color: petroleo),
            ),

            Positioned(
              right: 9,
              top: 747,
              height: 30,
              child: TextButton(
                onPressed: () {
                  ir(2);
                },
                child: Text(
                  'Ver todas →',
                  style: textoInter(
                    12,
                    color: verde,
                  ),
                ),
              ),
            ),

            Positioned(
              left: 14,
              top: 774,
              width: 1024,
              height: 114,
              child: listadoReciente(),
            ),

            // DECORACIÓN INFERIOR

            Positioned(
              left: 1187,
              top: 766,
              width: 253,
              height: 134,
              child: decoracionFinal(),
            ),
          ],
        ),
      ),
    );
  }


  Widget panel(Widget child) => Container(
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(color: const Color(0xFFF6ECE7), borderRadius: BorderRadius.circular(18), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 3))]), child: child);

  Widget accion(String texto, VoidCallback hacer, {bool borde = false}) => SizedBox(height: 48, child: OutlinedButton(
    onPressed: hacer,
    style: OutlinedButton.styleFrom(backgroundColor: borde ? crema : petroleo, foregroundColor: borde ? verde : Colors.white, side: const BorderSide(color: verde, width: 1.5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
    child: Text(texto, style: textoInter(15, color: borde ? verde : Colors.white))));

  Widget pantallaInterior(BuildContext context) => SizedBox(width: 1440, height: 900, child: ColoredBox(color: fondo, child: Stack(children: [
    Positioned(left: 0, top: 159, width: 380, height: 682, child: ClipRRect(borderRadius: const BorderRadius.only(topRight: Radius.circular(310)), child: Image.asset('assets/teatro.png', fit: BoxFit.cover))),
    Positioned(left: 15, top: 160, width: 325, height: 325, child: IgnorePointer(child: Container(decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: ambar.withValues(alpha: .7), width: 3))))),
    Positioned(left: 255, top: 201, width: 82, height: 78, child: Container(decoration: BoxDecoration(color: morado.withValues(alpha: .8), borderRadius: BorderRadius.circular(10)))),
    const Positioned(left: 0, top: 350, width: 36, height: 168, child: ColoredBox(color: petroleo)),
    const Positioned(left: 250, bottom: 0, width: 90, height: 76, child: ColoredBox(color: verde)),
    const Positioned(left: 340, bottom: 0, width: 60, height: 110, child: ColoredBox(color: morado)),
    const Positioned(left: 400, bottom: 0, width: 100, height: 58, child: ColoredBox(color: coral)),
    Positioned(left: 400, top: 185, right: 22, bottom: 45, child: pagina == 1 ? registro() : pagina == 2 ? listado() : seguimiento()),
    Positioned(left: 0, top: 0, child: encabezado(context)),
  ])));

  Widget campo(String etiqueta, String pista, IconData icono, {TextInputType? tipo, int lineas = 1, bool obligatorio = true}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(etiqueta, style: textoInter(16, color: verde)), const SizedBox(height: 8),
    TextFormField(keyboardType: tipo, maxLines: lineas, style: textoNormal(15), decoration: InputDecoration(hintText: pista, prefixIcon: lineas == 1 ? Icon(icono, color: verde) : null, filled: true, fillColor: crema, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)), contentPadding: const EdgeInsets.all(14)), validator: (v) { if (obligatorio && (v == null || v.trim().isEmpty)) return 'Completa este campo'; if (tipo == TextInputType.emailAddress && !(v ?? '').contains('@')) return 'Correo no válido'; return null; }),
  ]);

  Widget registro() => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    SizedBox(width: 310, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('REGISTRO  ─────────', style: textoInter(16)), const SizedBox(height: 20), Text('Únete a\nnuestra academia', style: titulo(43)), const SizedBox(height: 30), Text('¡Da el primer paso y forma parte de nuestra comunidad!', style: textoNormal(20)), const SizedBox(height: 20), Text('Inscríbete y descubre nuestras propuestas artísticas. Te acompañamos en cada paso.', style: textoNormal(20)), const SizedBox(height: 32),
      for (final item in ['Acceso a talleres y eventos exclusivos', 'Aprende técnicas nuevas', 'Mantente al día con nuestras novedades']) Padding(padding: const EdgeInsets.only(bottom: 22), child: Row(children: [const CircleAvatar(radius: 29, backgroundColor: Color(0xFFC9D8D6), child: Icon(Icons.star, color: petroleo)), const SizedBox(width: 15), Expanded(child: Text(item, style: textoInter(15, color: verde)))])),
    ])), const SizedBox(width: 25), Expanded(child: panel(Form(key: formulario, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Regístrate', style: titulo(43)), const SizedBox(height: 24),
      Row(children: [Expanded(child: campo('Nombre *','Tu nombre', Icons.person_outline)), const SizedBox(width: 24), Expanded(child: campo('Apellido *','Tu apellido', Icons.person_outline))]), const SizedBox(height: 20),
      Row(children: [Expanded(child: campo('Correo electrónico *','tu@email.com', Icons.email_outlined, tipo: TextInputType.emailAddress)), const SizedBox(width: 24), Expanded(child: campo('Teléfono *','Número de teléfono', Icons.phone_outlined, tipo: TextInputType.phone))]), const SizedBox(height: 20),
      Text('Tipo de taller *', style: textoInter(16, color: verde)), const SizedBox(height: 8), DropdownButtonFormField<String>(initialValue: taller, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)), filled: true, fillColor: crema), hint: const Text('Selecciona una opción'), items: ['Grupo Elite','Grupo General'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) => setState(() => taller = v), validator: (v) => v == null ? 'Selecciona un taller' : null), const SizedBox(height: 20),
      campo('Mensaje','Solicito información sobre...', Icons.message, lineas: 3, obligatorio: false), const SizedBox(height: 22), Center(child: SizedBox(width: 490, child: accion('Registrarse   →', () { if (!formulario.currentState!.validate()) return; showDialog<void>(context: context, builder: (ctx) => AlertDialog(backgroundColor: const Color(0xFFF6ECE7), title: Text('¡Registro confirmado!', style: titulo(30), textAlign: TextAlign.center), content: Text('Gracias por registrarte en el Laboratorio Escénico.', style: textoNormal(15)), actionsAlignment: MainAxisAlignment.center, actions: [accion('Entendido', () { Navigator.pop(ctx); formulario.currentState?.reset(); setState(() => taller = null); })])); }))),
    ]))))]);

  DateTime fechaDe(String s) { final p = s.split('/'); return DateTime(int.parse(p[2]), int.parse(p[1]), int.parse(p[0])); }
  Widget etiquetaEstado(String e) => estado(e, e == 'Resuelta' ? const Color(0xFFB5D9CF) : e == 'En curso' ? const Color(0xFFD8CBD9) : const Color(0xFFEED4A5), e == 'Resuelta' ? verde : e == 'En curso' ? morado : const Color(0xFF79562C));
  Widget listado() {
    final datos = incidencias.where((r) => (filtro == 'Todos' || r[3] == filtro) && '${r[0]} ${r[1]}'.toLowerCase().contains(consulta.toLowerCase()) && (fechas == null || (!fechaDe(r[2]).isBefore(fechas!.start) && !fechaDe(r[2]).isAfter(fechas!.end)))).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('LISTADO DE INCIDENCIAS  ─────────', style: textoInter(16)), const SizedBox(height: 20), Text('Todas tus incidencias', style: titulo(43)), Text('Consulta el listado completo de tus solicitudes.', style: textoNormal(18)), const SizedBox(height: 20), Row(children: [Expanded(child: TextField(controller: buscar, onChanged: (v) => setState(() {consulta = v; hoja = 0;}), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Busca por código o descripción...', border: OutlineInputBorder()))), const SizedBox(width: 12), DropdownButton<String>(value: filtro, items: ['Todos','En curso','Pendiente','Resuelta'].map((v) => DropdownMenuItem(value:v, child: Text(v))).toList(), onChanged: (v) => setState(() {filtro = v!; hoja = 0;})), const SizedBox(width: 12), accion(fechas == null ? 'Rango de fechas' : 'Cambiar fechas', () async { final r = await showDateRangePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime(2035)); if (mounted && r != null) setState(() {fechas = r; hoja = 0;}); }, borde: true), if (fechas != null) IconButton(onPressed: () => setState(() => fechas = null), icon: const Icon(Icons.close))]), const SizedBox(height: 24),
    panel(Column(children: [Table(columnWidths: const {0: FlexColumnWidth(1.2),1: FlexColumnWidth(2.4),2: FlexColumnWidth(1.3),3: FlexColumnWidth(1),4: FlexColumnWidth(1.4)}, defaultVerticalAlignment: TableCellVerticalAlignment.middle, border: TableBorder.all(color: const Color(0xFFDDD5C9)), children: [TableRow(decoration: const BoxDecoration(color: Color(0xFFE8DCC4)), children: ['N.º DE INCIDENCIA','DESCRIPCIÓN','FECHA DE REGISTRO','ESTADO','ACCIÓN'].map((v) => Padding(padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 5), child: Text(v, textAlign: TextAlign.center, style: textoInter(12)))).toList()), for(final r in datos) TableRow(children: [for(final v in r.take(3)) Padding(padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 12), child: Text(v, style: textoNormal(15))), Center(child: etiquetaEstado(r[3])), Padding(padding: const EdgeInsets.all(8), child: accion('Ver detalles →', () => setState(() {seleccion = incidencias.indexOf(r); pagina = 3;}), borde: true))])]), if(datos.isEmpty) const Padding(padding: EdgeInsets.all(25), child: Text('No se encontraron incidencias.'))])), const SizedBox(height: 20), Align(alignment: Alignment.centerRight, child: Text('Página 1 de 1', style: textoNormal(15)))]);
  }
  Widget seguimiento() { final r = incidencias[seleccion]; final resuelta = r[3] == 'Resuelta'; final curso = r[3] != 'Pendiente'; return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SEGUIMIENTO DE INCIDENCIA  ─────', style: textoInter(15)), const SizedBox(height: 25), Text('Detalle de tu solicitud', style: titulo(41)), Text('Consulta el estado y progreso de tu incidencia', style: textoNormal(17)), const SizedBox(height: 25), panel(Column(children: [Row(children: [const CircleAvatar(radius: 37, backgroundColor: morado, child: Icon(Icons.laptop, color: Colors.white, size: 40)), const SizedBox(width: 18), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(r[0], style: textoInter(28, color: verde)), Text(r[1], style: textoNormal(15))])), etiquetaEstado(r[3])]), const Divider(height: 38), Row(children: [const Icon(Icons.calendar_today, color: verde), const SizedBox(width: 10), Expanded(child: Text('Fecha de registro\n${r[2]}', style: textoNormal(15))), const Icon(Icons.access_time), const SizedBox(width: 10), Expanded(child: Text('Última actualización\n${r[0] == "INC-024" ? "01/12/2026" : r[2]}', style: textoNormal(15)))])])), const SizedBox(height: 35), accion('←  Volver al listado', () => ir(2), borde: true)])), const SizedBox(width: 20), Expanded(child: Column(children: [panel(SizedBox(height: 470, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [paso('Solicitud registrada', r[2], 'Tu incidencia ha sido recibida correctamente.', true), paso('En proceso', curso ? 'Equipo técnico' : 'Pendiente', 'El equipo técnico revisará tu solicitud.', curso), paso('Resolución', resuelta ? 'Completada' : 'Pendiente', resuelta ? 'Tu incidencia ha sido resuelta.' : 'Te notificaremos cuando se resuelva.', resuelta)]))), const SizedBox(height: 30), accion(avisos ? 'Desactivar avisos' : 'Recibir notificaciones', () {setState(() => avisos = !avisos); mensaje(context, avisos ? 'Preferencia de avisos activada (demostración)' : 'Avisos desactivados');})]))]); }
  Widget paso(String tituloPaso, String fecha, String detalle, bool hecho) => Padding(padding: const EdgeInsets.symmetric(vertical: 18), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(hecho ? Icons.check_circle : Icons.radio_button_unchecked, color: verde, size: 34), const SizedBox(width: 20), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(tituloPaso, style: textoInter(23, color: verde)), Text(fecha, style: textoNormal(16, color: Colors.grey)), Text(detalle, style: textoNormal(16))]))]));

  // ADAPTACIÓN PROPORCIONAL AL NAVEGADOR

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final escala = constraints.maxWidth / 1440;

          return SingleChildScrollView(
            child: SizedBox(
              width: constraints.maxWidth,
              height: 900 * escala,
              child: FittedBox(
                fit: BoxFit.contain,
                alignment: Alignment.topCenter,
                child: pagina == 0 ? pantalla(context) : pantallaInterior(context),
              ),
            ),
          );
        },
      ),
    );
  }
}
