import 'package:flutter/material.dart';

class CarrosselFotos extends StatefulWidget {
  // Agora passamos a lista como parâmetro para o componente ser reutilizável
  final List<String> imagens;

  const CarrosselFotos({super.key, required this.imagens});

  @override
  State<CarrosselFotos> createState() => _CarrosselFotosState();
}

class _CarrosselFotosState extends State<CarrosselFotos> {
  // PageController continua aqui para controlar o movimento
  final PageController controller = PageController(viewportFraction: 0.35);

  @override
  void dispose() {
    controller
        .dispose(); // Boa prática: descartar o controller quando não usar mais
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
              // Usamos widget.imagens para acessar a lista que vem de fora
              itemCount: widget.imagens.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF75CED3),
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        // Acessa o caminho da imagem na lista recebida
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
