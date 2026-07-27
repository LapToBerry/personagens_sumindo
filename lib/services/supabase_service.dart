import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/personagem.dart';

class SupabaseService {

  final banco = Supabase.instance.client;

  Future<List<Personagem>> buscarTodos() async {

    final response = await banco
        .from("personagens")
        .select()
        .order("created_at", ascending: false);

    return response
        .map<Personagem>((e) => Personagem.fromMap(e))
        .toList();
  }

  Future<void> inserir(Personagem personagem) async {

    await banco
        .from("personagens")
        .insert(personagem.toMap());
  }

  Future<void> editar(Personagem personagem) async {

    await banco
        .from("personagens")
        .update(personagem.toMap())
        .eq("id", personagem.id!);
  }

  Future<void> excluir(String id) async {

    await banco
        .from("personagens")
        .delete()
        .eq("id", id);
  }

  Future<List<Personagem>> pesquisar(String nome) async {

    final response = await banco
        .from("personagens")
        .select()
        .ilike("nome", "%$nome%");

    return response
        .map<Personagem>((e) => Personagem.fromMap(e))
        .toList();
  }
}