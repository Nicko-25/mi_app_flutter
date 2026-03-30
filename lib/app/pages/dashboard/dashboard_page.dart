import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF), // Fondo grisáceo muy claro
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header: Saludo y Notificaciones
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Bienvenido de nuevo",
                        style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                      ),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1C2230),
                          ),
                          children: [
                            TextSpan(text: "Hola, "),
                            TextSpan(
                              text: "Admin!",
                              style: TextStyle(color: Color(0xFF4285F4)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _buildNotificationIcon(),
                ],
              ),

              const SizedBox(height: 30),

              // Card de Resumen de Factura
              _buildSummaryCard(),

              const SizedBox(height: 40),

              // Sección Servicios
              const Text(
                "Servicios",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 20),

              // Grid de Servicios
              Row(
                children: [
                  Expanded(
                    child: _buildServiceCard(
                      title: "Mis créditos",
                      subtitle: "Gestiona tus pagos",
                      icon: Icons.assignment_outlined,
                      iconColor: const Color(0xFF4285F4),
                      bgColor: const Color(0xFFE8F0FE),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildServiceCard(
                      title: "Créditos",
                      subtitle: "Solicitud de crédito",
                      icon: Icons.trending_up_rounded,
                      iconColor: Colors.orange,
                      bgColor: const Color(0xFFFFF4E5),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // Bottom Navigation Bar Flotante
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // Card Principal de Información
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Información resumen",
            style: TextStyle(color: Color(0xFF4285F4), fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const Text(
            "Factura: MCSCR-3216",
            style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 5),
          const Text(
            "Valor a pagar",
            style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "\$205.000",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2230),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 6, left: 2),
                child: Text(".00", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 18)),
              ),
            ],
          ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Vence en", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text("4 días", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1C2230))),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.account_balance_wallet_outlined, size: 18),
                label: const Text("Pagar"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Cards de Servicios
  Widget _buildServiceCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 5),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationIcon() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: const Badge(
        backgroundColor: Colors.orange,
        smallSize: 10,
        child: Icon(Icons.notifications_none_rounded, color: Color(0xFF1C2230)),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 50, right: 50),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.home_filled, true),
          _buildNavItem(Icons.person_outline, false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: isActive
          ? const BoxDecoration(color: Color(0xFF4285F4), shape: BoxShape.circle)
          : null,
      child: Icon(icon, color: isActive ? Colors.white : Colors.grey),
    );
  }
}