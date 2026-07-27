import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/personagem.dart';
import '../providers/personagem_provider.dart';
import '../screens/edicao_screen.dart';

class PersonagemCard extends StatelessWidget {
  final Personagem personagem;

  const PersonagemCard({
    super.key,
    required this.personagem,
  });

  void _confirmarExclusao(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Excluir Personagem"),
        content: Text("Deseja realmente remover ${personagem.nome}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancelar"),
          ),
          TextButton(
            onPressed: () {
              if (personagem.id != null) {
                context.read<PersonagemProvider>().excluir(personagem.id!);
              }
              Navigator.pop(ctx);
            },
            child: const Text("Excluir", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: personagem.foto != null && personagem.foto!.isNotEmpty
                  ? NetworkImage(personagem.foto!)
                  : null,
              child: personagem.foto == null || personagem.foto!.isEmpty
                  ? const Icon(Icons.person, size: 35)
                  : null,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personagem.nome,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text("Série: ${personagem.serie}"),
                  Text("Local: ${personagem.localizacao}"),
                  Text("Popularidade: ${personagem.popularidade}"),
                  if (personagem.habilidade.isNotEmpty)
                    Text("Habilidade: ${personagem.habilidade}"),
                  Text(
                    "Data: ${DateFormat("dd/MM/yyyy").format(personagem.dataRegistro)}",
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EdicaoScreen(personagem: personagem),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _confirmarExclusao(context),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}