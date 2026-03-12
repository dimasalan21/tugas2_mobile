import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Map nama file gambar ke icon yang sesuai
IconData _getProductIcon(String image) {
  switch (image) {
    case 'iphone.png':
      return Icons.phone_iphone;
    case 'mousekeyboard.png':
      return Icons.mouse;
    case 'laptop.png':
      return Icons.laptop;
    case 'tablet.png':
      return Icons.tablet;
    case 'pendrive.png':
      return Icons.usb;
    case 'floppy.png':
      return Icons.save;
    default:
      return Icons.devices;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Product Layout'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Product Listing")),
        body: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(2.0, 10.0, 2.0, 10.0),
          children: const <Widget>[
            ProductBox(
                name: "iPhone",
                description: "iPhone is the stylist phone ever",
                price: 1000,
                image: "iphone.png",
                details:
                    "The iPhone features a stunning Super Retina XDR display, A-series chip for blazing performance, advanced dual-camera system with Night mode, and 5G connectivity. Available in multiple finishes with up to 512GB storage."),
            ProductBox(
                name: "Mouse & Keyboard",
                description: "Pixel is the most featureful phone ever",
                price: 800,
                image: "mousekeyboard.png",
                details:
                    "Ergonomic wireless mouse and keyboard combo with ultra-quiet keys, customizable shortcuts, and up to 24-month battery life. Compatible with Windows, macOS, and Linux. Features a precision optical sensor and adjustable DPI settings."),
            ProductBox(
                name: "Laptop",
                description: "Laptop is most productive development tool",
                price: 2000,
                image: "laptop.png",
                details:
                    "High-performance laptop powered by the latest Intel Core i9 processor, 32GB RAM, and 1TB NVMe SSD. Equipped with a 15.6\" 4K OLED display, dedicated NVIDIA GPU, and all-day battery life. Perfect for developers, designers, and content creators."),
            ProductBox(
                name: "Tablet",
                description: "Tablet is the most useful device ever for meeting",
                price: 1500,
                image: "tablet.png",
                details:
                    "A powerful 11-inch tablet with a ProMotion display supporting 120Hz refresh rate, M2 chip, and support for Apple Pencil. Features an ultra-wide front camera for Center Stage, all-day battery, and comes with Wi-Fi 6E and optional 5G."),
            ProductBox(
                name: "Pendrive",
                description: "Pendrive is useful storage medium",
                price: 100,
                image: "pendrive.png",
                details:
                    "USB 3.2 Gen 2 flash drive offering read speeds up to 400MB/s and 256GB capacity. Compact metal casing with retractable connector and password protection. Compatible with USB-A and USB-C ports via included adapter."),
            ProductBox(
                name: "Floppy Drive",
                description: "Floppy drive is useful rescue storage medium",
                price: 20,
                image: "floppy.png",
                details:
                    "External USB floppy disk drive supporting 1.44MB standard floppy disks. Plug-and-play with no drivers needed on most operating systems. Lightweight and portable — ideal for recovering legacy data and retro computing enthusiasts."),
          ],
        ));
  }
}

class ProductBox extends StatelessWidget {
  const ProductBox(
      {super.key,
      required this.name,
      required this.description,
      required this.price,
      required this.image,
      required this.details});

  final String name;
  final String description;
  final int price;
  final String image;
  final String details;

  void _showProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.deepPurple),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product image
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _getProductIcon(image),
                    size: 64,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              // Short description
              Text(
                description,
                style: const TextStyle(
                    fontStyle: FontStyle.italic, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              // Detailed description
              const Text(
                "Detail Produk:",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
              const SizedBox(height: 6),
              Text(
                details,
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 12),
              const Divider(),
              // Price tag
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.attach_money,
                      color: Colors.green, size: 20),
                  Text(
                    "Harga: \$$price",
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Tutup",
                  style: TextStyle(color: Colors.deepPurple)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("$name ditambahkan ke keranjang!")),
                );
              },
              child: const Text("Tambah ke Keranjang"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(2),
        height: 120,
        child: Card(
            clipBehavior: Clip.hardEdge,
            child: InkWell(
              onTap: () => _showProductDialog(context),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getProductIcon(image),
                    size: 48,
                    color: Colors.deepPurple,
                  ),
                ),
                Expanded(
                  child: Container(
                      padding: const EdgeInsets.all(5),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          Text(name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          Text(description),
                          Text("Price: \$$price"),
                        ],
                      )),
                )
              ]),
            )));
  }
}