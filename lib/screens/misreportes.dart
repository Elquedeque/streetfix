import 'package:flutter/material.dart';

// Modelo simple para los datos de un reporte
class Reporte {
  final String imagen;
  final String ciudad;
  final String colonia;
  final String calle1;
  final String calle2;
  final String descripcion;

  Reporte({
    required this.imagen,
    required this.ciudad,
    required this.colonia,
    required this.calle1,
    required this.calle2,
    required this.descripcion,
  });
}

class MisReportesScreen extends StatefulWidget {
  const MisReportesScreen({super.key});

  @override
  State<MisReportesScreen> createState() => _MisReportesScreenState();
}

class _MisReportesScreenState extends State<MisReportesScreen> {
  // Lista de reportes de ejemplo - AHORA VACÍA
  final List<Reporte> _reportes = [
    // Plantilla de cómo agregar un reporte:
    // Reporte(
    //   imagen: 'assets/bache_reporte.png', // <-- Debes tener esta imagen
    //   ciudad: 'Hermosillo, Sonora, Mexico',
    //   colonia: 'Sahuaro Indeco',
    //   calle1: 'Sobre Av. Mendoza',
    //   calle2: 'Privada X',
    //   descripcion: 'Gran bache en la avenida.',
    // ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.hasClients && _pageController.page != null) {
        setState(() {
          _currentPage = _pageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usamos un color de fondo claro como en la imagen
      backgroundColor: const Color(0xFFE3F2FD), // Azul muy claro
      body: SafeArea(
        child: Column(
          children: [
            // 1. AppBar personalizada
            _buildCustomAppBar(context),

            // 2. Imagen del Mapa
            Image.asset(
              'assets/map_image.png', // <-- Debes tener esta imagen
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            // 3. PageView para los reportes (o mensaje si está vacío)
            Expanded(
              child: _reportes.isEmpty
                  // 3a. MENSAGE SI ESTÁ VACÍO
                  ? const Center(
                      child: Text(
                        "No tienes reportes guardados.",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  // 3b. PAGEVIEW SI HAY REPORTES
                  : PageView.builder(
                      controller: _pageController,
                      itemCount: _reportes.length,
                      itemBuilder: (context, index) {
                        return _buildReportCard(_reportes[index]);
                      },
                    ),
            ),

            // 4. Indicador de página (solo si hay reportes)
            if (_reportes.isNotEmpty) _buildPageIndicator(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- Widgets de Ayuda ---

  Widget _buildCustomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 28),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Text(
            "Mis Reportes",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(Reporte reporte) {
    // Estilos de texto
    const TextStyle labelStyle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    );
    const TextStyle dataStyle = TextStyle(
      fontSize: 17,
      color: Colors.black54,
      fontWeight: FontWeight.w500,
    );

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen del reporte
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                reporte.imagen,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            // Información del reporte
            _buildInfoRow(
              label: "Ciudad:",
              data: reporte.ciudad,
              l: labelStyle,
              d: dataStyle,
            ),
            _buildInfoRow(
              label: "Colonia:",
              data: reporte.colonia,
              l: labelStyle,
              d: dataStyle,
            ),
            _buildInfoRow(
              label: "Calle:",
              data: reporte.calle1,
              l: labelStyle,
              d: dataStyle,
            ),
            if (reporte.calle2.isNotEmpty)
              _buildInfoRow(
                label: "Calle:",
                data: reporte.calle2,
                l: labelStyle,
                d: dataStyle,
              ),
            _buildInfoRow(
              label: "Descripcion:",
              data: reporte.descripcion,
              l: labelStyle,
              d: dataStyle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required String label,
    required String data,
    required TextStyle l,
    required TextStyle d,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(text: '$label ', style: l),
            TextSpan(text: data, style: d),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_reportes.length, (index) {
        return Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == index
                ? const Color(0xFF1565C0) // Azul oscuro
                : Colors.grey[400],
          ),
        );
      }),
    );
  }
}
