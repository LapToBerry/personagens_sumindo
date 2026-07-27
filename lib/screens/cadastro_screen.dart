import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';

import '../models/personagem.dart';
import '../services/supabase_service.dart';
import '../services/image_service.dart';
import 'dart:io';


class CadastroScreen extends StatefulWidget {

  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();

}


class _CadastroScreenState extends State<CadastroScreen> {


  final nomeController = TextEditingController();
  final serieController = TextEditingController();
  final localController = TextEditingController();
  final popularidadeController = TextEditingController();
  final habilidadeController = TextEditingController();
  final observacoesController = TextEditingController();


  DateTime? dataSelecionada;


  XFile? imagem;


  bool salvando = false;


  final service = SupabaseService();



  Future escolherData() async {


    final data = await showDatePicker(

      context: context,

      firstDate: DateTime(2000),

      lastDate: DateTime.now(),

      initialDate: DateTime.now(),

    );


    if(data != null){

      setState(() {

        dataSelecionada = data;

      });

    }

  }



  Future escolherImagem() async {


    final picker = ImagePicker();


    final foto = await picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,

    );


    if(foto != null){

      setState(() {

        imagem = foto;

      });

    }

  }





  Future salvar() async {


    if(nomeController.text.isEmpty ||
       serieController.text.isEmpty ||
       localController.text.isEmpty ||
       dataSelecionada == null){


      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content:
          Text(
            "Preencha todos os campos obrigatórios",
          ),

        ),

      );


      return;

    }



    setState(() {

      salvando = true;

    });



    String? urlFoto;



    if(imagem != null){

      urlFoto = await ImageService.uploadImagem(imagem!);

    }





    final personagem = Personagem(

      nome: nomeController.text,

      serie: serieController.text,

      localizacao: localController.text,

      dataRegistro: dataSelecionada!,

      popularidade:
      int.tryParse(
        popularidadeController.text,
      ) ?? 0,


      habilidade:
      habilidadeController.text,


      observacoes:
      observacoesController.text,


      foto: urlFoto,

    );





    await service.inserir(personagem);



    setState(() {

      salvando = false;

    });



    if(mounted){

      Navigator.pop(context);

    }


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
          "Novo Personagem",
        ),

      ),



      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),


        child: Column(

          children: [


            GestureDetector(

              onTap: escolherImagem,


              child: CircleAvatar(

                radius: 55,


                backgroundImage:

                imagem != null

                ? FileImage(
                    File(imagem!.path)
                  )

                : null,


                child:

                imagem == null

                ? const Icon(
                    Icons.add_a_photo,
                    size: 40,
                  )

                : null,


              ),

            ),



            const SizedBox(height:20),



            campo(
              nomeController,
              "Nome do personagem",
            ),


            campo(
              serieController,
              "Série de origem",
            ),


            campo(
              localController,
              "Local encontrado",
            ),



            const SizedBox(height:10),



            ListTile(

              leading:
              const Icon(
                Icons.calendar_month,
              ),


              title:

              Text(

                dataSelecionada == null

                ? "Selecionar data"

                :

                DateFormat(
                  "dd/MM/yyyy",
                ).format(
                  dataSelecionada!,
                ),

              ),


              onTap:
              escolherData,


            ),





            campo(

              popularidadeController,

              "Popularidade / Carisma",

              tipoNumero:true,

            ),





            campo(

              habilidadeController,

              "Habilidade especial",

            ),




            campo(

              observacoesController,

              "Observações",

              linhas:4,

            ),





            const SizedBox(height:20),




            SizedBox(

              width:
              double.infinity,


              child:

              ElevatedButton(

                onPressed:

                salvando

                ? null

                : salvar,


                child:

                salvando

                ?

                const CircularProgressIndicator()

                :

                const Text(
                  "Cadastrar",
                ),


              ),

            )


          ],

        ),

      ),

    );

  }







  Widget campo(

    TextEditingController controller,

    String texto,

    {

    int linhas = 1,

    bool tipoNumero = false

    }

  ){


    return Padding(

      padding:
      const EdgeInsets.only(
        bottom:15,
      ),


      child:

      TextField(

        controller:controller,


        maxLines:linhas,


        keyboardType:

        tipoNumero

        ?

        TextInputType.number

        :

        TextInputType.text,



        decoration:

        InputDecoration(

          labelText:texto,


          border:

          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(15),

          ),

        ),


      ),

    );

  }


}