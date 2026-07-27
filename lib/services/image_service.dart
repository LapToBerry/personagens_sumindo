import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/personagem.dart';
import '../providers/personagem_provider.dart';
import '../services/image_service.dart';

class EdicaoScreen extends StatefulWidget {
  final Personagem personagem;

  const EdicaoScreen({super.key, required this.personagem});

  @override
  State<EdicaoScreen> createState() => _EdicaoScreenState();
}

class _EdicaoScreenState extends State<EdicaoScreen> {
  late TextEditingController nomeController;
  late TextEditingController serieController;
  late TextEditingController localController;
  late TextEditingController popularidadeController;
  late TextEditingController habilidadeController;
  late TextEditingController observacoesController;

  DateTime? dataSelecionada;
  XFile? novaImagem;
  bool salvando = false;

  @override
  void initState() {
    super.initState();
    nomeController = TextEditingController(text: widget.personagem.nome);
    serieController = TextEditingController(text: widget.personagem.serie);
    localController = TextEditingController(text: widget.personagem.localizacao);
    popularidadeController =
        TextEditingController(text: widget.personagem.popularidade.toString());
    habilidadeController =
        TextEditingController(text: widget.personagem.habilidade);
    observacoesController =
        TextEditingController(text: widget.personagem.observacoes);
    dataSelecionada = widget.personagem.dataRegistro;
  }

  Future<void> escolherData() async {
    final data = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: dataSelecionada ?? DateTime.now(),
    );

    if (data != null) {
      setState(() {
        dataSelecionada = data;
      });
    }
  }

  Future<void> escolherImagem() async {
    final picker = ImagePicker();
    final foto = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (foto != null) {
      setState(() {
        novaImagem = foto;
      });
    }
  }

  Future<void> salvar() async {
    if (nomeController.text.isEmpty ||
        serieController.text.isEmpty ||
        localController.text.isEmpty ||
        dataSelecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha todos os campos obrigatórios")),
      );
      return;
    }

    setState(() {
      salvando = true;
    });

    String? urlFoto = widget.personagem.foto;

    if (novaImagem != null) {
      urlFoto = await ImageService.uploadImagem(novaImagem!);
    }

    final personagemAtualizado = Personagem(
      id: widget.personagem.id,
      nome: nomeController.text,
      serie: serieController.text,
      localizacao: localController.text,
      dataRegistro: dataSelecionada!,
      popularidade: int.tryParse(popularidadeController.text) ?? 0,
      habilidade: habilidadeController.text,
      observacoes: observacoesController.text,
      foto: urlFoto,
    );

    if (mounted) {
      await context.read<PersonagemProvider>().editar(personagemAtualizado);
      setState(() {
        salvando = false;
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Editar Personagem"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: escolherImagem,
              child: CircleAvatar(
                radius: 55,
                backgroundImage: novaImagem != null
                    ? FileImage(File(novaImagem!.path)) as ImageProvider
                    : (widget.personagem.foto != null && widget.personagem.foto!.isNotEmpty
                        ? NetworkImage(widget.personagem.foto!)
                        : null),
                child: (novaImagem == null && widget.personagem.foto == null)
                    ? const Icon(Icons.add_a_photo, size: 40)
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            campo(nomeController, "Nome do personagem"),
            campo(serieController, "Série de origem"),
            campo(localController, "Local encontrado"),
            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text(
                dataSelecionada == null
                    ? "Selecionar data"
                    : DateFormat("dd/MM/yyyy").format(dataSelecionada!),
              ),
              onTap: escolherData,
            ),
            campo(popularidadeController, "Popularidade / Carisma", tipoNumero: true),
            campo(habilidadeController, "Habilidade especial"),
            campo(observacoesController, "Observações", linhas: 4),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: salvando ? null : salvar,
                child: salvando
                    ? const CircularProgressIndicator()
                    : const Text("Salvar Alterações"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget campo(
    TextEditingController controller,
    String texto, {
    int linhas = 1,
    bool tipoNumero = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: linhas,
        keyboardType: tipoNumero ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: texto,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}