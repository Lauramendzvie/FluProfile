import 'package:flutter/material.dart';
import '../components/botao_padrao.dart';

class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    const corFundo = Color(0xFF983791);
    const corTopoRodape = Color(0xFF6B1565);
    const corBlocoFoto = Color(0xFFD479D1);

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
                _botaoMenu(context, "ABOUT ME", true, '/home'),
                _botaoMenu(context, "THE ONES", false, '/fotos'),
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fotoMosaico(
                        width: 150,
                        height: 200,
                        caminho: "images/perfil.png", // !
                        cor: corBlocoFoto,
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Text(
                          "Hello! my name is Laura and im 17 years old!\n\n"
                          "Im a very extrovert person and i also enjoy design and discovering new ways of expressing myself in all forms of art!\n\n"
                          "I Currently work at BOSCH and i also study a technical course at SENAI Roberto Mange!",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  const Center(
                    child: Text(
                      "What makes me get up\nfrom bed everyday?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            _fotoMosaico(
                              height: 100,
                              caminho: "images/curinthia.png",
                              cor: corBlocoFoto,
                            ), // !
                            const SizedBox(height: 10),
                            _fotoMosaico(
                              height: 180,
                              caminho: "images/hp.png",
                              cor: corBlocoFoto,
                            ), // !
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [
                            const Text(
                              "Those are the reasons i'm here and standing!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _fotoMosaico(
                              height: 100,
                              caminho: "images/photoday.png",
                              cor: corBlocoFoto,
                            ), // !
                            const SizedBox(height: 10),
                            _fotoMosaico(
                              height: 180,
                              caminho: "images/senai.png",
                              cor: corBlocoFoto,
                            ), // !
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Center(
                    child: BotaoPadrao(
                      texto: "Check out more photos!",
                      onPressed: () => Navigator.pushNamed(context, '/fotos'),
                    ),
                  ),
                  const SizedBox(height: 20),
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
                  children: const [
                    Expanded(
                      child: Text(
                        "Get to know me\nbetter!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _fotoMosaico({
    double? width,
    required double height,
    required String caminho,
    required Color cor,
  }) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(4),
        image: DecorationImage(
          image: AssetImage(caminho), // !
          fit: BoxFit.cover,
          onError: (e, s) => const Icon(Icons.image, color: Colors.white24),
        ),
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
      onTap: () =>
          !ativo ? Navigator.pushReplacementNamed(context, rota) : null,
      child: Text(
        texto,
        style: TextStyle(
          color: ativo ? const Color(0xFF983791) : Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _linkRodape(String texto) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(
      texto,
      style: const TextStyle(color: Colors.white, fontSize: 12),
    ),
  );
}
