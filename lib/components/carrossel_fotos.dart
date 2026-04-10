import 'package:flutter/material.dart';

class CarrosselFotos extends StatefulWidget {
  final List<String> imagens;

  const CarrosselFotos({super.key, required this.imagens});

  @override
  State<CarrosselFotos> createState() => _CarrosselFotosState();
}

class _CarrosselFotosState extends State<CarrosselFotos> {
  final PageController controller = PageController(viewportFraction: 0.35);

  @override
  void dispose() {
    controller
        .dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              controller.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: controller,
              padEnds: false,
              itemCount: widget.imagens.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF75CED3),
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage(widget.imagens[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          IconButton(
            onPressed: () {
              controller.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            icon: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
