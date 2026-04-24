import 'package:flutter/material.dart';
import 'carrinho_page.dart';
import 'cadastro_page.dart';
import 'favoritos_page.dart';

void main() {
  runApp(const MyApp());
}

//Cadastro de Usuarios
class Usuario {
  String nome;
  String email;
  String senha;
  String telefone;
  DateTime? dataNascimento;
  String? sexo;

  Usuario({
    required this.nome,
    required this.email,
    required this.senha,
    required this.telefone,
    this.dataNascimento,
    this.sexo,
  });
}

Usuario? usuarioLogado;

// Modelo de viagem
class Viagem {
  final String nome;
  final String imagem;
  final double preco;
  int quantidade;

  Viagem({
    required this.nome,
    required this.imagem,
    required this.preco,
    this.quantidade = 1,
  });
}

// Lista global do carrinho
List<Viagem> carrinho = [];
List<Viagem> favoritos = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agência de Viagens',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _goToCarrinho() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CarrinhoPage()));
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeContent(onViagensTap: () => _onItemTapped(1)),
      const ViagensPage(),
      const CadastroPage(),
      const FavoritosPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.flight), label: 'Viagens'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: Color(0xFF34568B),
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToCarrinho,
        backgroundColor: Colors.green,
        child: const Icon(Icons.shopping_cart, color: Colors.white),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  final VoidCallback onViagensTap;

  const HomeContent({super.key, required this.onViagensTap});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  void _scrollLeft() {
    final newPos = _scrollController.offset - 140;
    _scrollController.animateTo(
      newPos < 0 ? 0 : newPos,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollRight() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final newPos = _scrollController.offset + 140;
    _scrollController.animateTo(
      newPos > maxScroll ? maxScroll : newPos,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final estados = [
      Viagem(nome: 'Acre', imagem: 'assets/ac.jpg', preco: 350),
      Viagem(nome: 'Alagoas', imagem: 'assets/al.jpeg', preco: 480),
      Viagem(nome: 'Amapá', imagem: 'assets/ap.jpeg', preco: 400),
      Viagem(nome: 'Amazonas', imagem: 'assets/am.jpg', preco: 600),
      Viagem(nome: 'Bahia', imagem: 'assets/ba.png', preco: 550),
      Viagem(nome: 'Ceará', imagem: 'assets/ce.png', preco: 520),
      Viagem(nome: 'Distrito Federal', imagem: 'assets/df.png', preco: 450),
      Viagem(nome: 'Espírito Santo', imagem: 'assets/es.png', preco: 470),
      Viagem(nome: 'Goiás', imagem: 'assets/go.png', preco: 500),
      Viagem(nome: 'Maranhão', imagem: 'assets/ma.png', preco: 480),
      Viagem(nome: 'Mato Grosso', imagem: 'assets/mt.png', preco: 490),
      Viagem(nome: 'Mato Grosso do Sul', imagem: 'assets/ms.png', preco: 510),
      Viagem(nome: 'Minas Gerais', imagem: 'assets/mg.png', preco: 540),
      Viagem(nome: 'Pará', imagem: 'assets/pa.png', preco: 530),
      Viagem(nome: 'Paraíba', imagem: 'assets/pb.png', preco: 470),
      Viagem(nome: 'Paraná', imagem: 'assets/pr.png', preco: 580),
      Viagem(nome: 'Pernambuco', imagem: 'assets/pe.png', preco: 490),
      Viagem(nome: 'Piauí', imagem: 'assets/pi.png', preco: 430),
      Viagem(nome: 'Rio de Janeiro', imagem: 'assets/rj.png', preco: 650),
      Viagem(nome: 'Rio Grande do Norte', imagem: 'assets/rn.png', preco: 460),
      Viagem(nome: 'Rio Grande do Sul', imagem: 'assets/rs.png', preco: 620),
      Viagem(nome: 'Rondônia', imagem: 'assets/ro.png', preco: 440),
      Viagem(nome: 'Roraima', imagem: 'assets/rr.png', preco: 400),
      Viagem(nome: 'Santa Catarina', imagem: 'assets/sc.png', preco: 500),
      Viagem(nome: 'São Paulo', imagem: 'assets/sp.jpeg', preco: 600),
      Viagem(nome: 'Sergipe', imagem: 'assets/se.jpg', preco: 410),
      Viagem(nome: 'Tocantins', imagem: 'assets/to.jpg', preco: 430),
    ];

    return Column(
      children: [
        Container(
          color: const Color(0xFF34568B),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage("assets/logo-blue.png"),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Pesquisar:',
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: const Icon(Icons.search, color: Colors.grey),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Todos os Destinos",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 12),
                SizedBox(
                  height: 140,
                  child: Stack(
                    children: [
                      ListView.separated(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 48),
                        itemCount: estados.length,
                        separatorBuilder:
                            (context, index) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final estado = estados[index];
                          return _buildDestinoCarrossel(estado);
                        },
                      ),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: _scrollLeft,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_forward),
                            onPressed: _scrollRight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Formulário de ofertas e atendimento
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Receba nossas ofertas',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFFDF2EF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            TextField(
                              controller: _nomeController,
                              decoration: InputDecoration(
                                hintText: 'Nome:',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _emailController,
                              decoration: InputDecoration(
                                hintText: 'Email:',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Sua Mensagem foi enviada com sucesso!',
                                    ),
                                  ),
                                );
                                _nomeController.clear();
                                _emailController.clear();
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF9B233),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 8,
                                ),
                                child: Text(
                                  'Enviar',
                                  style: TextStyle(
                                    fontStyle: FontStyle.italic,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Concordo em receber comunicações, ofertas e compartilhar meus dados pessoais com a JWB.',
                              style: TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Center(
                        child: Text(
                          'Atendimento',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Image.asset('../assets/logo-sf.png', height: 80),
                      ),
                      const SizedBox(height: 12),
                      const Center(
                        child: Text(
                          'JWB VIAGENS E TURISMO LTDA.\n60.873.856/0001-01 Av. Celso dos Santos, 1395 -\nVila Joaniza, São Paulo - SP, 04658-241',
                          style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDestinoCarrossel(Viagem viagem) {
    return GestureDetector(
      onTap: widget.onViagensTap,
      child: Container(
        width: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                viagem.imagem,
                height: 80,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                viagem.nome,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ViagensPage extends StatelessWidget {
  const ViagensPage({super.key});

  void adicionarAoCarrinho(BuildContext context, Viagem viagem) {
    final existente = carrinho.indexWhere((v) => v.nome == viagem.nome);
    if (existente != -1) {
      carrinho[existente].quantidade++;
    } else {
      carrinho.add(viagem);
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Adicionado ao carrinho')));
  }

  @override
  Widget build(BuildContext context) {
    final cidades = [
      Viagem(nome: 'Acre', imagem: 'assets/ac.jpg', preco: 350),
      Viagem(nome: 'Alagoas', imagem: 'assets/al.jpeg', preco: 480),
      Viagem(nome: 'Amapá', imagem: 'assets/ap.jpeg', preco: 400),
      Viagem(nome: 'Amazonas', imagem: 'assets/am.jpg', preco: 600),
      Viagem(nome: 'Bahia', imagem: 'assets/ba.png', preco: 550),
      Viagem(nome: 'Ceará', imagem: 'assets/ce.png', preco: 520),
      Viagem(nome: 'Distrito Federal', imagem: 'assets/df.png', preco: 450),
      Viagem(nome: 'Espírito Santo', imagem: 'assets/es.png', preco: 470),
      Viagem(nome: 'Goiás', imagem: 'assets/go.png', preco: 500),
      Viagem(nome: 'Maranhão', imagem: 'assets/ma.png', preco: 480),
      Viagem(nome: 'Mato Grosso', imagem: 'assets/mt.png', preco: 490),
      Viagem(nome: 'Mato Grosso do Sul', imagem: 'assets/ms.png', preco: 510),
      Viagem(nome: 'Minas Gerais', imagem: 'assets/mg.png', preco: 540),
      Viagem(nome: 'Pará', imagem: 'assets/pa.png', preco: 530),
      Viagem(nome: 'Paraíba', imagem: 'assets/pb.png', preco: 470),
      Viagem(nome: 'Paraná', imagem: 'assets/pr.png', preco: 580),
      Viagem(nome: 'Pernambuco', imagem: 'assets/pe.png', preco: 490),
      Viagem(nome: 'Piauí', imagem: 'assets/pi.png', preco: 430),
      Viagem(nome: 'Rio de Janeiro', imagem: 'assets/rj.png', preco: 650),
      Viagem(nome: 'Rio Grande do Norte', imagem: 'assets/rn.png', preco: 460),
      Viagem(nome: 'Rio Grande do Sul', imagem: 'assets/rs.png', preco: 620),
      Viagem(nome: 'Rondônia', imagem: 'assets/ro.png', preco: 440),
      Viagem(nome: 'Roraima', imagem: 'assets/rr.png', preco: 400),
      Viagem(nome: 'Santa Catarina', imagem: 'assets/sc.png', preco: 500),
      Viagem(nome: 'São Paulo', imagem: 'assets/sp.jpeg', preco: 600),
      Viagem(nome: 'Sergipe', imagem: 'assets/se.jpg', preco: 410),
      Viagem(nome: 'Tocantins', imagem: 'assets/to.jpg', preco: 430),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cidades.length,
      itemBuilder: (context, index) {
        final cidade = cidades[index];
        final jaFavoritado = favoritos.any((f) => f.nome == cidade.nome);

        return StatefulBuilder(
          builder: (context, setStateCard) {
            bool isFavorite = jaFavoritado;

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.asset(
                          cidade.imagem,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.white,
                          ),
                          onPressed: () {
                            setStateCard(() {
                              isFavorite = !isFavorite;

                              if (isFavorite) {
                                favoritos.add(cidade);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${cidade.nome} adicionado aos favoritos',
                                    ),
                                  ),
                                );
                              } else {
                                favoritos.removeWhere(
                                  (f) => f.nome == cidade.nome,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${cidade.nome} removido dos favoritos',
                                    ),
                                  ),
                                );
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cidade.nome,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: const [
                            Chip(
                              label: Text('7.0'),
                              backgroundColor: Colors.green,
                              labelStyle: TextStyle(color: Colors.white),
                              visualDensity: VisualDensity.compact,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Reserva online',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Pacote completo para ${cidade.nome} com passeios e hospedagem inclusos.',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'R\$ ${cidade.preco.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            ElevatedButton(
                              onPressed:
                                  () => adicionarAoCarrinho(context, cidade),
                              child: const Text('Comprar'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
