import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../components/botao_padrao.dart';

class TelaFotos extends StatelessWidget {
  const TelaFotos({super.key});

  @override
  Widget build(BuildContext context) {
    const corFundo = Color(0xFF387E8E);
    const corTopoRodape = Color(0xFF135866);

    return Scaffold(
      backgroundColor: corFundo,
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _botaoMenu(context, "ABOUT ME", false, '/home'),
                _botaoMenu(context, "THE ONES", true, '/fotos'),
              ],
            ),
          ),

          Container(height: 15, color: corTopoRodape),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Those are the\nreasons i'm here\nand standing!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "My only ones !",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  const SizedBox(height: 30),

                  // PRIMEIRO CARROSSEL
                  const _CarrosselFotosPersonalizado(
                    listaImagens: [
                      "images/laulauvi.png", // !
                      "images/laulau.png", // !
                      "images/lautoria.png", // !
                    ],
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    "Could never be more thankfull for them and for who they are and make me become everyday",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 30),

                  // SEGUNDO CARROSSEL
                  const _CarrosselFotosPersonalizado(
                    listaImagens: [
                      "images/lvl.png", // !
                      "images/vileo.png", // !
                      "images/leonardo.png", // !
                    ],
                  ),

                  const SizedBox(height: 40),

                  Center(
                    child: BotaoPadrao(
                      texto: "Return to the home page",
                      onPressed: () =>
                          Navigator.pushReplacementNamed(context, '/home'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            width: double.infinity,
            color: corTopoRodape,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Get to know me\nbetter!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.arrow_back_ios, color: Colors.white, size: 30),
                  ],
                ),
                const SizedBox(height: 10),
                _linkRodape("Lauramendzvie on GitHub"),
                _linkRodape("Lauramendzs on Instagram"),
                _linkRodape("Laura Mendes Vieira on Linkedin"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _botaoMenu(
    BuildContext context,
    String texto,
    bool ativo,
    String rota,
  ) {
    return GestureDetector(
      onTap: () {
        if (!ativo) Navigator.pushReplacementNamed(context, rota);
      },
      child: Text(
        texto,
        style: TextStyle(
          color: ativo ? const Color(0xFF387E8E) : Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _linkRodape(String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        texto,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _CarrosselFotosPersonalizado extends StatelessWidget {
  final List<String> listaImagens;
  const _CarrosselFotosPersonalizado({required this.listaImagens});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 150,
        viewportFraction: 0.4,
        enlargeCenterPage: true,
        enableInfiniteScroll: true,
        autoPlay: true,
      ),
      items: listaImagens.map((caminho) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(caminho),
              fit: BoxFit.cover,
              onError: (e, s) =>
                  const Icon(Icons.broken_image, color: Colors.white30),
            ),
          ),
        );
      }).toList(),
    );
  }
}
