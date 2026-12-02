import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Controller didaftarkan satu kali dan dapat digunakan oleh kedua halaman.
  Get.put(CounterController());

  runApp(const CounterApp());
}

class CounterController extends GetxController {
  // Reactive variable: perubahan nilainya dapat diamati oleh Obx.
  final RxInt counter = 0.obs;

  void increment() {
    counter.value++;

    update();

    if (counter.value > 0 && counter.value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter mencapai ${counter.value}. Terus semangat!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.indigo,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
    }
  }

  void decrement() {
    counter.value--;
    update();
  }

  void confirmReset() {

    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      buttonColor: Colors.indigo,
      onCancel: () {},
      onConfirm: () {
        counter.value = 0;
        update();
        Get.back();
      },
    );
  }
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum GetX Counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum GetX Counter'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.exposure_plus_1,
                size: 75,
                color: Colors.indigo,
              ),
              const SizedBox(height: 18),
              const Text(
                'Pilih Versi Counter',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.autorenew),
                  label: const Text('Versi 1 — Obx (Reactive)'),
                  onPressed: () => Get.to(() => const CounterObxPage()),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Versi 2 — GetBuilder (Manual)'),
                  onPressed: () =>
                      Get.to(() => const CounterGetBuilderPage()),
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Kedua versi menggunakan CounterController yang sama.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CounterObxPage extends GetView<CounterController> {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter — Obx'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nilai Counter', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            // Obx mengamati counter.value dan membangun ulang angka otomatis.
            // Tidak memerlukan setState() atau pemanggilan update() untuk Obx.
            Obx(
              () => Text(
                '${controller.counter.value}',
                style: const TextStyle(
                  fontSize: 68,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),

            const SizedBox(height: 28),
            CounterActionButtons(controller: controller),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                'Obx: UI mengamati perubahan nilai .obs dan diperbarui otomatis.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterGetBuilderPage extends GetView<CounterController> {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter — GetBuilder'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nilai Counter', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            GetBuilder<CounterController>(
              builder: (logic) => Text(
                '${logic.counter.value}',
                style: const TextStyle(
                  fontSize: 68,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),

            const SizedBox(height: 28),
            CounterActionButtons(controller: controller),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                'GetBuilder: UI diperbarui setelah update() dipanggil manual di controller.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterActionButtons extends StatelessWidget {
  final CounterController controller;

  const CounterActionButtons({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filled(
              onPressed: controller.decrement,
              icon: const Icon(Icons.remove),
              iconSize: 30,
            ),
            const SizedBox(width: 22),
            IconButton.filled(
              onPressed: controller.increment,
              icon: const Icon(Icons.add),
              iconSize: 30,
            ),
          ],
        ),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: controller.confirmReset,
          icon: const Icon(Icons.restart_alt),
          label: const Text('Reset'),
        ),
      ],
    );
  }
}
