import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/personagem_provider.dart';
import '../widgets/personagem_card.dart';
import 'cadastro_screen.dart';
import 'estatisticas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final pesquisaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<PersonagemProvider>().carregar();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PersonagemProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Personagens Perdidos"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: "Relatório de Estatísticas",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EstatisticasScreen(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Cadastrar"),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CadastroScreen(),
            ),
          );
          provider.carregar();
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: pesquisaController,
              decoration: InputDecoration(
                hintText: "Pesquisar personagem",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onChanged: (texto) {
                provider.pesquisar(texto);
              },
            ),
          ),
          Expanded(
            child: provider.carregando
                ? const Center(child: CircularProgressIndicator())
                : provider.lista.isEmpty
                    ? const Center(child: Text("Nenhum personagem cadastrado."))
                    : RefreshIndicator(
                        onRefresh: () async {
                          provider.carregar();
                        },
                        child: ListView.builder(
                          itemCount: provider.lista.length,
                          itemBuilder: (_, index) {
                            return PersonagemCard(
                              personagem: provider.lista[index],
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}