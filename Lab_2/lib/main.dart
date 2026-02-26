import 'package:flutter/material.dart';

// --- Phần 4: Ví dụ về OOP ---
class Vehicle {
  String brand;
  Vehicle(this.brand);
  String drive() => "$brand đang di chuyển";
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Dữ liệu từ logic của bạn
  int age = 25;
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  Vehicle myCar = Vehicle("VinFast");

  // Biến lưu trữ kết quả async
  String asyncData = "Đang chờ dữ liệu...";

  @override
  void initState() {
    super.initState();
    _loadData(); // Gọi hàm async khi ứng dụng bắt đầu
  }

  Future<void> _loadData() async {
    String result = await fetchData();
    setState(() {
      asyncData = result; // Cập nhật UI
    });
  }

  Future<String> fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
    return "Dữ liệu đã về từ Server!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kết quả Dart lên màn hình")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Tuổi: $age", style: const TextStyle(fontSize: 18)),
            const Divider(),

            const Text("Danh sách trái cây:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...fruits.map((f) => Text("- $f")).toList(),
            const Divider(),

            Text("OOP (Vehicle): ${myCar.drive()}"),
            const Divider(),

            const Text("Async Data:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            Text(asyncData),
          ],
        ),
      ),
    );
  }
}