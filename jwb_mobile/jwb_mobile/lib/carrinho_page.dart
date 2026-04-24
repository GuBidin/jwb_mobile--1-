import 'package:flutter/material.dart';
import 'main.dart'; // Importa a lista de carrinho e a classe Viagem

class CarrinhoPage extends StatefulWidget {
  const CarrinhoPage({super.key});

  @override
  State<CarrinhoPage> createState() => _CarrinhoPageState();
}

class _CarrinhoPageState extends State<CarrinhoPage> {
  void _aumentarQuantidade(int index) {
    setState(() {
      carrinho[index].quantidade++;
    });
  }

  void _diminuirQuantidade(int index) {
    setState(() {
      if (carrinho[index].quantidade > 1) {
        carrinho[index].quantidade--;
      } else {
        carrinho.removeAt(index);
      }
    });
  }

  double _calcularTotal() {
    return carrinho.fold(
      0.0,
      (soma, item) => soma + item.preco * item.quantidade,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
  title: Text(
    'Carrinho',
    style: TextStyle(color: Colors.white),
  ),
  backgroundColor: Colors.green,
),

      body: carrinho.isEmpty
          ? const Center(child: Text('Seu carrinho está vazio.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: carrinho.length,
                    itemBuilder: (context, index) {
                      final item = carrinho[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Image.asset(item.imagem, width: 50, height: 50, fit: BoxFit.cover),
                          title: Text(item.nome),
                          subtitle: Text('R\$${item.preco.toStringAsFixed(2)} x ${item.quantidade}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle, color: Colors.red),
                                onPressed: () => _diminuirQuantidade(index),
                              ),
                              Text(item.quantidade.toString()),
                              IconButton(
                                icon: const Icon(Icons.add_circle, color: Colors.green),
                                onPressed: () => _aumentarQuantidade(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: R\$${_calcularTotal().toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Compra finalizada com sucesso!')),
                          );
                          setState(() => carrinho.clear());
                        },
                      style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.green,
                     foregroundColor: Colors.white, 
                     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),

                          
                        ),
                        child: const Text('Finalizar Compra'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
