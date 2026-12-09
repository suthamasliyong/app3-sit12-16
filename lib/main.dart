import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MenuPage(),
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
      body: Column(
        children: [
          ElevatedButton(
              onPressed: (){
                Navigator.push(
                context,
                MaterialPageRoute(
                builder: (context) => const Calculate1Page(),
              ),
            );
          },
      child: const Text("คำนวณพื้นที่สี่เหลี่ยม"),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Calculate2Page(),
                ),
              );
            },
            child: const Text("คำนวณพื้นที่ขนมเปียกปูน"),
          ),
        ],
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
  
  void calculate(){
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
      body: Column(
        children: [
          TextField(
            controller: widthController,
            decoration: InputDecoration(
              label: Text("กว้าง (เมตร)"),
              icon: Icon(Icons.add_outlined,color: Colors.purple,)
            ),
          ),
          TextField(
            controller: lengthController,
            decoration: InputDecoration(
              label: Text("ยาว (เมตร)"),
              icon: Icon(Icons.add_outlined,color: Colors.purple,)
          ),),
          ElevatedButton(
              onPressed: calculate,
              child:Text("คำนวณ")
          ),
          Text("พื้นที่ = $area ตร.หน่วย"),
          ElevatedButton(
              onPressed:() {
                Navigator.pop(context);
              },
            child: const Text("ย้อนกลับ"),
          )
        ],
      )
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

  void calculate(){
    double diagonal1 = double.tryParse(diagonalController1.text) ?? 0;
    double diagonal2 = double.tryParse(diagonalController2.text) ?? 0;
    setState(() {
      area = (diagonal1 * diagonal2)/2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('คำนวณพื้นที่ขนมเปียกปูน')),
        body: Column(
          children: [
            TextField(
              controller: diagonalController1,
              decoration: InputDecoration(
                  label: Text("เส้นทแยง 1"),
                  icon: Icon(Icons.numbers_rounded,color: Colors.purple,)
              ),
            ),
            TextField(
              controller: diagonalController2,
              decoration: InputDecoration(
                  label: Text("เส้นทแยง 2"),
                  icon: Icon(Icons.numbers_rounded,color: Colors.purple,)
              ),
            ),
            ElevatedButton(
                onPressed: calculate,
                child:Text("คำนวณ")
            ),
            SizedBox(height: 26,),
            Text("พื้นที่ขนมเปียกปูน = $area ตร.หน่วย",
            style: TextStyle(fontSize: 20)),
            SizedBox(height: 26,),
            ElevatedButton(
              onPressed:() {
                Navigator.pop(context);
              },
              child: const Text("ย้อนกลับ"),
            )
          ],
        )
    );
  }
}
