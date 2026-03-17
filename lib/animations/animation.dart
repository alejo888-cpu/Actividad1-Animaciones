import 'package:flutter/material.dart';

class SecondAnimationPage extends StatefulWidget {
  const SecondAnimationPage({super.key});

  @override
  State<SecondAnimationPage> createState() => _SecondAnimationPageState();
}

class _SecondAnimationPageState extends State<SecondAnimationPage>
    with SingleTickerProviderStateMixin {
  Offset position = const Offset(100, 100);
  late AnimationController controller;
  late Animation<Offset> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  void volverConFisica(Offset start) {
    animation = Tween<Offset>(begin: start, end: const Offset(100, 100))
        .animate(
          CurvedAnimation(
            parent: controller,
            curve: Curves.elasticOut, // 🔥 efecto físico
          ),
        );

    controller.forward(from: 0);

    animation.addListener(() {
      setState(() {
        position = animation.value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Arrastrable con física")),
      body: Stack(
        children: [
          Positioned(
            left: position.dx,
            top: position.dy,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  position += details.delta;
                });
              },
              onPanEnd: (_) {
                volverConFisica(position);
              },
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    "Arrástrame",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
