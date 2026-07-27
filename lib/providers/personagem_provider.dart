import 'package:flutter/material.dart';

import '../models/personagem.dart';
import '../services/supabase_service.dart';

class PersonagemProvider extends ChangeNotifier {

  final service = SupabaseService();

  List<Personagem> lista = [];

  bool carregando = false;

  Future carregar() async {

    carregando = true;

    notifyListeners();

    lista = await service.buscarTodos();

    carregando = false;

    notifyListeners();

  }

  Future pesquisar(String nome) async {

    if(nome.isEmpty){

      carregar();

      return;

    }

    lista = await service.pesquisar(nome);

    notifyListeners();

  }

}