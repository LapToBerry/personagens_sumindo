import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/personagem_provider.dart';

class EstatisticasScreen extends StatelessWidget {
  const EstatisticasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PersonagemProvider>();
    final porSerie = provider.obterEstatisticasPorSerie();
    final total = provider.obterTotalPersonagens();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Relatório & Estatísticas"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total de Personagens:",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "$total",
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Personagens por Série/Gênero:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: porSerie.isEmpty
                  ? const Center(child: Text("Nenhum dado disponível."))
                  : ListView.builder(
                      itemCount: porSerie.length,
                      itemBuilder: (context, index) {
                        final key = porSerie.keys.elementAt(index);
                        final val = porSerie[key];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.tv),
                            title: Text(key),
                            trailing: CircleAvatar(
                              child: Text("$val"),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}