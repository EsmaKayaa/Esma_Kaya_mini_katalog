import 'package:flutter/material.dart';

void main() {
  runApp(const EsmaKatalogApp());
}

// ---------------- 1. VERİ MODELİ  ----------------
class Urun {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String image;

  Urun({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.image,
  });

  // Dolar fiyatını ($999) toplama işlemi için sayıya dönüştüren yardımcı metot
  double get fiyatNumerik {
    final temizFiyat = price.replaceAll('\$', '').replaceAll(',', '');
    return double.tryParse(temizFiyat) ?? 0.0;
  }
}

// ---------------- 2. WANTAPI MOCK DATA ----------------
final List<Urun> tumUrunler = [
  Urun(
    id: 1,
    name: "iPhone 15 Pro",
    tagline: "Titanium. So strong. So light. So Pro.",
    description:
        "The iPhone 15 Pro is the first iPhone to feature an aerospace-grade titanium design, making it lighter and more durable than ever before.",
    price: "\$999",
    image: "https://wantapi.com/assets/images/iphone.png",
  ),
  Urun(
    id: 2,
    name: "iPhone 15",
    tagline: "New camera. New design. Newphoria.",
    description:
        "The iPhone 15 features a stunning new design with color-infused back glass and a contoured aerospace-grade aluminum enclosure.",
    price: "\$799",
    image: "https://wantapi.com/assets/images/iphone_pink.png",
  ),
  Urun(
    id: 3,
    name: "iPhone 15 Plus",
    tagline: "Huge screen. Huge battery life.",
    description:
        "The iPhone 15 Plus offers a huge Super Retina XDR display that brings your content to life with vibrant colors and incredible detail.",
    price: "\$899",
    image: "https://wantapi.com/assets/images/iphone_yellow.png",
  ),
  Urun(
    id: 4,
    name: "iPhone 14",
    tagline: "Wonderfull.",
    description:
        "The iPhone 14 takes a huge leap in battery life and durability, making it a total powerhouse for its price.",
    price: "\$699",
    image: "https://wantapi.com/assets/images/iphone_blue.png",
  ),
  Urun(
    id: 6,
    name: "MacBook Pro 16\"",
    tagline: "Mind-blowing. Head-turning.",
    description:
        "The MacBook Pro 16-inch is the most advanced Mac laptop ever, powered by the M3 Max chip for extreme performance.",
    price: "\$2,499",
    image: "https://wantapi.com/assets/images/macbook.png",
  ),
  Urun(
    id: 7,
    name: "MacBook Pro 14\"",
    tagline: "Pro to the max.",
    description:
        "The MacBook Pro 14-inch is pro to the max, featuring the M3 Pro chip for serious workflow power and efficiency.",
    price: "\$1,599",
    image: "https://wantapi.com/assets/images/macbook_silver.png",
  ),
  Urun(
    id: 12,
    name: "iPad Air",
    tagline: "Light. Bright. Full of might.",
    description:
        "The iPad Air combines serious performance with a thin and light design, making it a versatile tool for creativity.",
    price: "\$599",
    image: "https://wantapi.com/assets/images/ipad_air.png",
  ),
  Urun(
    id: 15,
    name: "Apple Watch Series 9",
    tagline: "Smarter. Brighter. Mightier.",
    description:
        "The Apple Watch Series 9 is smarter, brighter, and mightier, powered by the custom S9 SiP for a boost in performance.",
    price: "\$399",
    image: "https://wantapi.com/assets/images/watch_series9.png",
  ),
  Urun(
    id: 17,
    name: "AirPods Pro (2nd Gen)",
    tagline: "Adaptive Audio.",
    description:
        "The AirPods Pro (2nd Generation) feature the new H2 chip, delivering smarter noise cancellation and superior sound.",
    price: "\$249",
    image: "https://wantapi.com/assets/images/airpods.png",
  ),
  Urun(
    id: 20,
    name: "HomePod Mini",
    tagline: "Color-pop.",
    description:
        "The HomePod Mini is jam-packed with innovation, delivering unexpectedly big sound for a speaker of its size.",
    price: "\$99",
    image: "https://wantapi.com/assets/images/homepod_mini.png",
  ),
];

// ---------------- 3. ANA UYGULAMA YAPISI ----------------
class EsmaKatalogApp extends StatelessWidget {
  const EsmaKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF48FB1)),
      ),
      home: const KatalogAnaSayfa(),
    );
  }
}

// ---------------- 4. ANA SAYFA (DİNAMİK) ----------------
class KatalogAnaSayfa extends StatefulWidget {
  const KatalogAnaSayfa({super.key});

  @override
  State<KatalogAnaSayfa> createState() => _KatalogAnaSayfaState();
}

class _KatalogAnaSayfaState extends State<KatalogAnaSayfa> {
  List<Urun> sepetim = [];
  List<Urun> sergilenenler = List.from(tumUrunler);

  void urunAra(String kelime) {
    setState(() {
      sergilenenler = tumUrunler
          .where((u) => u.name.toLowerCase().contains(kelime.toLowerCase()))
          .toList();
    });
  }

  void sepeteEkle(Urun urun) {
    setState(() {
      sepetim.add(urun);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Discover',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [_sepetButonu(context), const SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find your perfect device.',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 15),

            // SEARCH BAR
            TextField(
              onChanged: urunAra,
              decoration: InputDecoration(
                hintText: 'Search products',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
            const SizedBox(height: 15),

            // ORIGINAL WANTAPI BANNER
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                'https://wantapi.com/assets/banner.png',
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 80,
                  color: const Color(0xFFFFE4E6),
                  child: const Center(
                    child: Text(
                      'GIFT STORE 🛍️',
                      style: TextStyle(
                        color: Color(0xFFAD1457),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // PRODUCT GRID (GRIDVIEW)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sergilenenler.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) => _urunKarti(sergilenenler[index]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sepetButonu(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SepetSayfasi(sepetListesi: sepetim),
          ),
        );
        setState(() {});
      },
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          const Padding(
            padding: EdgeInsets.all(4.0),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 28,
              color: Colors.black87,
            ),
          ),
          if (sepetim.isNotEmpty)
            CircleAvatar(
              radius: 8,
              backgroundColor: const Color(0xFFAD1457),
              child: Text(
                sepetim.length.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _urunKarti(Urun urun) {
    return GestureDetector(
      onTap: () async {
        final sonuc = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UrunDetaySayfasi(urun: urun)),
        );
        if (sonuc == true) sepeteEkle(urun);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFFFE4E6)),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Center(
                  child: Image.network(
                    urun.image,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.devices, color: Color(0xFFF48FB1)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    urun.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    urun.tagline,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    urun.price,
                    style: const TextStyle(
                      color: Color(0xFFF48FB1),
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFE4E6),
                        foregroundColor: const Color(0xFFAD1457),
                        elevation: 0,
                        shape: const StadiumBorder(),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {
                        sepeteEkle(urun);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${urun.name} added to cart! ✨'),
                            backgroundColor: const Color(0xFFAD1457),
                            duration: const Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text(
                        'Add',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- 5. DETAY SAYFASI (DETAYLI BİLGİ EKRANI) ----------------
class UrunDetaySayfasi extends StatelessWidget {
  final Urun urun;
  const UrunDetaySayfasi({super.key, required this.urun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Back', style: TextStyle(fontSize: 16)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: urun.id,
              child: Center(
                child: Image.network(
                  urun.image,
                  height: 220,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              urun.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              urun.tagline,
              style: const TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 5),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  urun.description,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  urun.price,
                  style: const TextStyle(
                    fontSize: 26,
                    color: Color(0xFFAD1457),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF48FB1),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(
                        'Add to Cart 💖',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- 6. SEPET SAYFASI (BOŞ/DOLU DURUM KONTROLLÜ) ----------------
class SepetSayfasi extends StatefulWidget {
  final List<Urun> sepetListesi;
  const SepetSayfasi({super.key, required this.sepetListesi});

  @override
  State<SepetSayfasi> createState() => _SepetSayfasiState();
}

class _SepetSayfasiState extends State<SepetSayfasi> {
  @override
  Widget build(BuildContext context) {
    double toplam = widget.sepetListesi.fold(
      0,
      (sum, item) => sum + item.fiyatNumerik,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cart',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: widget.sepetListesi.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Add items to start shopping',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: widget.sepetListesi.length,
                    itemBuilder: (context, index) {
                      final item = widget.sepetListesi[index];
                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: Colors.grey[200]!),
                        ),
                        child: ListTile(
                          leading: Image.network(
                            item.image,
                            width: 45,
                            height: 45,
                            fit: BoxFit.contain,
                          ),
                          title: Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          subtitle: Text(
                            item.price,
                            style: const TextStyle(
                              color: Color(0xFFF48FB1),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                widget.sepetListesi.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            '\$${toplam.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 22,
                              color: Color(0xFFAD1457),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Order successfully placed! 🌸'),
                                backgroundColor: Colors.black87,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: const Text(
                            'Checkout',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
