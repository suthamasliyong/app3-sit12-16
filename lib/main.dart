import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ธีมกลางของแอป: สีม่วงเป็นหลัก มุมโค้งมน ปุ่มและช่องกรอกหน้าตาเหมือนกันทุกหน้า
    final colorScheme = ColorScheme.fromSeed(seedColor: Colors.purple);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF8F4FC),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: colorScheme.onPrimary,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.purple.shade100),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.purple.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.purple, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            minimumSize: const Size.fromHeight(54),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.primary,
            minimumSize: const Size.fromHeight(54),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            side: BorderSide(color: colorScheme.primary, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// กล่องแสดงผลลัพธ์ (ใช้ร่วมกันทั้ง 2 หน้าคำนวณ)
class _ResultBox extends StatelessWidget {
  const _ResultBox({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.purple.shade800,
        ),
      ),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Icon(Icons.calculate_rounded,
                  size: 88, color: Colors.purple.shade400),
              const SizedBox(height: 12),
              Text(
                'เลือกรูปที่ต้องการคำนวณ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.purple.shade900,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.crop_square_rounded),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Calculate1Page(),
                    ),
                  );
                },
                label: const Text("คำนวณพื้นที่สี่เหลี่ยม"),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.diamond_outlined),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Calculate2Page(),
                    ),
                  );
                },
                label: const Text("คำนวณพื้นที่ขนมเปียกปูน"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  final widthController = TextEditingController();
  final lengthController = TextEditingController();
  double area = 0;

  void calculate() {
    double width = double.tryParse(widthController.text) ?? 0;
    double height = double.tryParse(lengthController.text) ?? 0;
    setState(() {
      area = width * height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยม')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: widthController,
                decoration: const InputDecoration(
                  label: Text("กว้าง (เมตร)"),
                  prefixIcon: Icon(Icons.add_outlined, color: Colors.purple),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: lengthController,
                decoration: const InputDecoration(
                  label: Text("ยาว (เมตร)"),
                  prefixIcon: Icon(Icons.add_outlined, color: Colors.purple),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: calculate,
                child: const Text("คำนวณ"),
              ),
              const SizedBox(height: 24),
              _ResultBox(text: "พื้นที่ = $area ตร.หน่วย"),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("ย้อนกลับ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//คำนวณหน้า 2
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  final diagonalController1 = TextEditingController();
  final diagonalController2 = TextEditingController();
  double area = 0;

  void calculate() {
    double diagonal1 = double.tryParse(diagonalController1.text) ?? 0;
    double diagonal2 = double.tryParse(diagonalController2.text) ?? 0;
    setState(() {
      area = (diagonal1 * diagonal2) / 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่ขนมเปียกปูน')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: diagonalController1,
                decoration: const InputDecoration(
                  label: Text("เส้นทแยง 1"),
                  prefixIcon:
                  Icon(Icons.numbers_rounded, color: Colors.purple),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: diagonalController2,
                decoration: const InputDecoration(
                  label: Text("เส้นทแยง 2"),
                  prefixIcon:
                  Icon(Icons.numbers_rounded, color: Colors.purple),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: calculate,
                child: const Text("คำนวณ"),
              ),
              const SizedBox(height: 26),
              _ResultBox(text: "พื้นที่ขนมเปียกปูน = $area ตร.หน่วย"),
              const SizedBox(height: 26),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("ย้อนกลับ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}