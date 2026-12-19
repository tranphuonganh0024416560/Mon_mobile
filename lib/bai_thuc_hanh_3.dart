import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'container_dimension_controller.dart';

void main() {
  runApp(
    ChangeNotifierProvider<ContainerDimensionController>(
      create: (_) => ContainerDimensionController(),
      child: const Lab3App(),
    ),
  );
}

class Lab3App extends StatelessWidget {
  const Lab3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 3 - Trần Phương Anh',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Page1(),
        '/second': (context) => const Page2(),
        '/third': (context) => const Page3(),
      },
    );
  }
}

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final TextEditingController _radiusInputController =
  TextEditingController(text: '50');

  @override
  void dispose() {
    _radiusInputController.dispose();
    super.dispose();
  }

  void _submitRadius() {
    context
        .read<ContainerDimensionController>()
        .updateRadius(_radiusInputController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1 - Khởi đầu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) {
                return Column(
                  children: [
                    Container(
                      width: controller.diameter,
                      height: controller.diameter,
                      decoration: const BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'r=${controller.radius.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _radiusInputController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: 'Bán kính (10 - 200 px)',
                          border: const OutlineInputBorder(),
                          errorText: controller.errorText,
                          errorStyle: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _submitRadius,
                        child: const Text('Cập nhật'),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/second'),
              child: const Text('Sang Page 2'),
            ),
          ],
        ),
      ),
    );
  }
}

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = context.watch<ContainerDimensionController>().radius;
    return Scaffold(
      appBar: AppBar(title: const Text('Page 2 - Trung gian')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bán kính hiện tại: ${radius.toStringAsFixed(0)} px'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Page3()),
                );
              },
              child: const Text('Sang Page 3'),
            ),
          ],
        ),
      ),
    );
  }
}

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = context.watch<ContainerDimensionController>().radius;
    return Scaffold(
      appBar: AppBar(title: const Text('Page 3 - Cuối')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bán kính cuối: ${radius.toStringAsFixed(0)} px'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Quay lại'),
            ),
          ],
        ),
      ),
    );
  }
}