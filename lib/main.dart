import 'package:flutter/material.dart';
import 'product_detail_page.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BeautyShopView(),
  ));
}

class BeautyShopView extends StatelessWidget {
  const BeautyShopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "LUXE ",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 1.2,
                ),
              ),
              TextSpan(
                text: "BEAUTY",
                style: TextStyle(
                  color: Color(0xffFF4D8D),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Badge(
              label: const Text("2"),
              backgroundColor: const Color(0xffFF4D8D),
              child: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ================= BODY =================
      body: Column(
        children: [
          // SECCIÓN SUPERIOR (Buscador y Categorías)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF0F5),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Buscar labiales, bases...",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        prefixIcon: Icon(Icons.search, color: Color(0xffFF4D8D)),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: const [
                      TabItem(title: "Todos", isActive: true),
                      SizedBox(width: 25),
                      TabItem(title: "Labiales", isActive: false),
                      SizedBox(width: 25),
                      TabItem(title: "Bases", isActive: false),
                      SizedBox(width: 25),
                      TabItem(title: "Sombras", isActive: false),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // SECCIÓN DE PRODUCTOS
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.72,
              children: [
                ProductCard(
                  image: "lipstick.webp",
                  name: "Velvet Matte Lipstick",
                  price: "\$24.00",
                  tag: "NUEVO",
                  onTap: () => _navigateToDetail(context, "Velvet Matte Lipstick"),
                ),
                ProductCard(
                  image: "base.jfif",
                  name: "Silk Finish Foundation",
                  price: "\$42.00",
                  onTap: () => _navigateToDetail(context, "Silk Finish Foundation"),
                ),
                ProductCard(
                  image: "paleta.jfif",
                  name: "Nude Dreams Palette",
                  price: "\$38.00",
                  tag: "NUEVO",
                  onTap: () => _navigateToDetail(context, "Nude Dreams Palette"),
                ),
                ProductCard(
                  image: "blush.jpg",
                  name: "Rose Glow Blush",
                  price: "\$28.00",
                  onTap: () => _navigateToDetail(context, "Rose Glow Blush"),
                ),
                ProductCard(
                  image: "primer.webp",
                  name: "Hydrating Primer",
                  price: "\$35.00",
                  tag: "NUEVO",
                  onTap: () => _navigateToDetail(context, "Hydrating Primer"),
                ),
                ProductCard(
                  image: "delineador.webp",
                  name: "Long-wear Eyeliner",
                  price: "\$22.00",
                  onTap: () => _navigateToDetail(context, "Long-wear Eyeliner"),
                ),
              ],
            ),
          ),
        ],
      ),

      // ================= MENÚ INFERIOR =================
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xffFF4D8D),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "TIENDA"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "BUSCAR"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "LISTA"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "PERFIL"),
        ],
      ),
    );
  }

  // Función de ayuda para navegar
  void _navigateToDetail(BuildContext context, String productName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProductDetailPage(),
      ),
    );
  }
}

// ================= COMPONENTES AUXILIARES =================

class TabItem extends StatelessWidget {
  final String title;
  final bool isActive;
  const TabItem({super.key, required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: isActive ? const Color(0xffFF4D8D) : Colors.grey[600],
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        if (isActive)
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 2,
            width: 24,
            decoration: BoxDecoration(
              color: const Color(0xffFF4D8D),
              borderRadius: BorderRadius.circular(10),
            ),
          )
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  final String? tag;
  final VoidCallback? onTap; // Agregado para la navegación

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    this.tag,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // GestureDetector para detectar el toque
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                      image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[200], child: const Icon(Icons.image_not_supported)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xffFF4D8D),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (tag != null)
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xffFF4D8D),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tag!,
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            const Positioned(
              top: 12,
              right: 12,
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 14,
                child: Icon(Icons.favorite_border, size: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}