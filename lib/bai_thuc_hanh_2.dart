import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2 - Trần Phương Anh',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainHomePage(),
    );
  }
}


class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _selectedIndex = 0;


  final List<Widget> _pages = const [
    UserFormPage(), // Trang chủ: Form nhập liệu (Bước 3)
    TravelTabPage(), // Tìm kiếm: TabBar du lịch (Bước 2)
    CameraPlaceholderPage(), // Chụp ảnh
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trần Phương Anh'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Trần Phương Anh'),
              accountEmail: Text('phuonganh.dthu@gmail.com'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 42, color: Colors.blue),
              ),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Hộp thư'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.mail),
              title: const Text('Chính'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Mạng xã hội'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Khuyến mãi'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Tìm kiếm',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Chụp ảnh',
          ),
        ],
      ),
    );
  }
}


class TravelTabPage extends StatelessWidget {
  const TravelTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: const [
          Material(
            color: Colors.blue,
            child: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.amber,
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
                Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
                Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(
                  child: Icon(Icons.directions_car, size: 120, color: Colors.blue),
                ),
                Center(
                  child: Icon(Icons.train, size: 120, color: Colors.orange),
                ),
                Center(
                  child: Icon(Icons.directions_bike, size: 120, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class CameraPlaceholderPage extends StatelessWidget {
  const CameraPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.camera_alt, size: 100, color: Colors.grey),
          SizedBox(height: 12),
          Text('Màn hình Chụp ảnh', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

// BƯỚC 3: Thiết kế Form thu thập thông tin người dùng an toàn
class UserFormPage extends StatefulWidget {
  const UserFormPage({super.key});

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _hoController = TextEditingController();
  final _tenController = TextEditingController();
  final _ngaySinhController = TextEditingController();

  String _gioiTinh = 'Nam';
  double _tuoi = 20;

  @override
  void dispose() {
    _hoController.dispose();
    _tenController.dispose();
    _ngaySinhController.dispose();
    super.dispose();
  }


  Future<void> _chonNgaySinh() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2006, 4, 4),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _ngaySinhController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }


  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final hoTen = '${_hoController.text.trim()} ${_tenController.text.trim()}';
      final ngaySinh = _ngaySinhController.text.trim();
      final gioiTinh = _gioiTinh;
      final tuoi = _tuoi.round();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Chúc mừng!'),
          content: Text(
            'Đã lưu thông tin thành công:\n'
                '- Họ và tên: $hoTen\n'
                '- Giới tính: $gioiTinh\n'
                '- Tuổi: $tuoi\n'
                '- Ngày sinh: $ngaySinh',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Xóa dữ liệu form sau khi xác nhận
                _formKey.currentState!.reset();
                _hoController.clear();
                _tenController.clear();
                _ngaySinhController.clear();
                setState(() {
                  _gioiTinh = 'Nam';
                  _tuoi = 20;
                });
              },
              child: const Text('Đóng'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Form thông tin người dùng',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),


            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _hoController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().length <= 3) {
                        return 'Phải nhập > 3 ký tự';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _tenController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().length <= 3) {
                        return 'Phải nhập > 3 ký tự';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Nhóm RadioButton chọn Giới tính (Nam/Nữ)
            const Text('Giới tính:', style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Nam'),
                    value: 'Nam',
                    groupValue: _gioiTinh,
                    onChanged: (value) {
                      setState(() => _gioiTinh = value!);
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Nữ'),
                    value: 'Nữ',
                    groupValue: _gioiTinh,
                    onChanged: (value) {
                      setState(() => _gioiTinh = value!);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),


            Text('Độ tuổi: ${_tuoi.round()}', style: const TextStyle(fontSize: 16)),
            Slider(
              value: _tuoi,
              min: 0,
              max: 100,
              divisions: 100,
              label: _tuoi.round().toString(),
              onChanged: (value) {
                setState(() => _tuoi = value);
              },
            ),
            const SizedBox(height: 8),


            TextFormField(
              controller: _ngaySinhController,
              readOnly: true,
              onTap: _chonNgaySinh,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _chonNgaySinh,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().length <= 3) {
                  return 'Vui lòng chọn ngày sinh (> 3 ký tự)';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),


            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Gửi thông tin', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}