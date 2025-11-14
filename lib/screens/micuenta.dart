import 'package:flutter/material.dart';
import 'package:streetfix/screens/ayuda.dart';

class MiCuentaScreen extends StatefulWidget {
  const MiCuentaScreen({super.key});

  @override
  State<MiCuentaScreen> createState() => _MiCuentaScreenState();
}

class _MiCuentaScreenState extends State<MiCuentaScreen> {
  // 1. La "memoria" de la pantalla. false = Viendo, true = Editando
  bool _isEditing = false;

  final TextStyle _labelStyle = const TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
  final TextStyle _dataStyle = const TextStyle(
    fontSize: 17,
    color: Color(0xFF1565C0), // Azul oscuro
    fontWeight: FontWeight.w500,
  );

  // Función para cambiar el modo
  void _toggleEditMode() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB3E5FC), Color(0xFF448AFF), Color(0xFF1565C0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // AppBar personalizada
              _buildCustomAppBar(context),

              // Tarjeta de Formulario
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Avatar
                        const Icon(
                          Icons.account_circle,
                          size: 100,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 25),

                        // --- Filas de Información ---
                        _buildInfoRow(
                          label: "Nombre:",
                          child: _isEditing
                              ? _buildTextField(hint: "Ingresa tu Nombre")
                              : Text("Ejemplo", style: _dataStyle),
                        ),
                        _buildInfoRow(
                          label: "Usuario:",
                          child: _isEditing
                              ? _buildTextField(
                                  hint: "Ingresa tu nuevo Usuario",
                                )
                              : Text("Ejemplo", style: _dataStyle),
                        ),
                        _buildInfoRow(
                          label: "Contraseña:",
                          child: _isEditing
                              ? _buildTextField(
                                  hint: "Ingresa tu nueva Contraseña",
                                  obscure: true,
                                )
                              : Text("••••••••••", style: _dataStyle),
                        ),
                        _buildInfoRow(
                          label: "Email:",
                          child: _isEditing
                              ? _buildTextField(hint: "Ingresa tu Email")
                              : Text("Ejemplo@gmail.com", style: _dataStyle),
                        ),
                        _buildInfoRow(
                          label: "Fecha Nacimiento:",
                          child: _isEditing
                              ? _buildTextField(hint: "XX/XX/XXXX")
                              : Text("12/04/20XX", style: _dataStyle),
                        ),

                        const SizedBox(height: 30),

                        // --- Botón Principal (Editar / Listo) ---
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5C7C94),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            // Llama a la función para cambiar de modo
                            onPressed: _toggleEditMode,
                            child: Text(
                              _isEditing ? "Listo" : "Editar",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // --- Botón de Ayuda (siempre visible) ---
                        const Text(
                          "¿Se presento algun Problema?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5C7C94),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return AyudaScreen();
                                  },
                                ),
                              );
                            },
                            child: const Text(
                              "Ayuda",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widgets de Ayuda ---

  Widget _buildCustomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 28),
                onPressed: () => Navigator.of(context).pop(),
              ),
              const Text(
                "Mi Cuenta",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Column(
              children: [Image.asset('assets/mascota.png', width: 60)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({required String label, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: _labelStyle),
          const SizedBox(width: 10),
          // Usamos Flexible para que el TextField o Texto no se desborde
          Flexible(
            child: Align(alignment: Alignment.centerRight, child: child),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({required String hint, bool obscure = false}) {
    return SizedBox(
      width: 180, // Ancho fijo para los campos de texto
      height: 40, // Altura fija
      child: TextField(
        obscureText: obscure,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
