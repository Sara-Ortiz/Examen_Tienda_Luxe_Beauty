import 'package:flutter/material.dart';
import 'carrito.dart';  

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;
  int selectedShadeIndex = 0;

  final List<Color> shades = [
    const Color(0xFFE31B4D), // Rojo vibrante
    const Color(0xFFBD143C), // Carmesí
    const Color(0xFFF26D7D), // Rosa coral
    const Color(0xFF900C3F), // Vino
    const Color(0xFFF9A3B1), // Rosa bebé
    const Color(0xFF800E34), // Borgoña
  ];

  @override
  Widget build(BuildContext context) {
    const Color activePink = Color(0xFFE92E8E);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.grey, size: 20),
          onPressed: () {},
        ),
        title: const Text(
          "Product Detail",
          style: TextStyle(color: Color(0xFF2D2D2D), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.share_outlined, color: Colors.grey), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_border, color: Colors.grey), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- IMAGEN DEL PRODUCTO ---
                  Stack(
                    children: [
                      Container(
                        height: 380,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?q=80&w=2070&auto=format&fit=crop', // Imagen de respaldo estética
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "BEST SELLER",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // --- TÍTULO Y PRECIO ---
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Velvet Matte Lipstick",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
                        ),
                      ),
                      Text(
                        "\$42.00",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: activePink),
                      ),
                    ],
                  ),
                  const Text(
                    "Ultra-Pigmented Finish",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 25),

                  // --- CAJA DE DESCRIPCIÓN ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8F9), // Rosa pálido de fondo
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "THE FORMULA",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.pinkAccent),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Indulge in our most luxurious matte finish yet. Formulated with rare botanical oils and hyaluronic acid, this lipstick glides on like silk while providing high-impact color that lasts for 12 hours without drying.",
                          style: TextStyle(fontSize: 14, color: Color(0xFF4A4A4A), height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),

                  // --- SELECCIÓN DE TONOS ---
                  const Text(
                    "SELECT SHADE",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF2D2D2D)),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 50,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: shades.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 15),
                      itemBuilder: (context, index) {
                        final isSelected = selectedShadeIndex == index;
                        return GestureDetector(
                          onTap: () => setState(() => selectedShadeIndex = index),
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: shades[index],
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(color: Colors.white, width: 3)
                                  : null,
                              boxShadow: isSelected
                                  ? [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6)]
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Current selection: Iconic Ruby",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // --- BARRA INFERIOR FIJA (CANTIDAD Y BOTÓN) ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, -5)),
              ],
            ),
            child: Row(
              children: [
                // Cantidad (+ / -)
                Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F6FA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: () {
                          if (quantity > 1) setState(() => quantity--);
                        },
                      ),
                      Text(
                        "$quantity",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: () => setState(() => quantity++),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),

                // BOTÓN AGREGAR AL CARRITO (AQUÍ ESTÁ LA MAGIA DEL FUNCIONAMIENTO)
                Expanded(
                  child: SizedBox(
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // 🟢 AQUÍ NAVEGA A LA VENTANA DE TU COMPAÑERO
                        Navigator.push(
                          context, 
                          MaterialPageRoute(
                            builder: (context) => const CarritoPage(),
                            ),
                          );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: activePink,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                      label: const Text(
                        "Add to Cart",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // --- BARRA DE NAVEGACIÓN INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: activePink,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: "SHOP"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "EXPLORE"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "SAVED"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "PROFILE"),
        ],
      ),
    );
  }
}