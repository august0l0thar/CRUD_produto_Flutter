import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:crud_produto_front/configs/config.dart';

class TelaInicial extends StatefulWidget{
  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              ElevatedButton(onPressed: carregaProdutos, child: Text("Carregar")),
              ElevatedButton(onPressed: inserirProdutos, child: Text("Inserir")),
              ElevatedButton(onPressed: deletarProdutos, child: Text("Deletar")),
              ElevatedButton(onPressed: atualizarProdutos, child: Text("Alterar")),
            ],
          ),
        ),
      ),
    ); 
  }

  Future<void> carregaProdutos() async {
    var response = await http.get(Uri.parse(Config.uri));
    if(response.statusCode == 200){
      print(response.body);
    }
    else{
      print(response.statusCode);
    }
  }

  Future<void> inserirProdutos() async {
    var response = await http.post(
      Uri.parse(Config.uri),
      headers: {"Content-Type" : "application/json"}, 
      body: jsonEncode({
        'nome' : 'Pringles',
        'valor' : '10.99'
      })
      );
    
      if(response.statusCode == 200 || response.statusCode == 201){
        print(response.body);
      }
      else{
        print(response.statusCode);
      }
  }

  void deletarProdutos() {
    /*var response = http.delete(Uri.parse(Config.uri, ));

    if(response.statusCode == 200 || response.statusCode == 201){
        print(response.body);
      }
      else{
        print(response.statusCode);
      }*/
  }

  Future<void> atualizarProdutos() async {
    var response = await http.put(
      Uri.parse('${Config.uri}/7'),
      headers: {"Content-Type" : "application/json"}, 
      body: jsonEncode({
        'nome' : 'Pringles',
        'valor' : '13'
      })
      );
    
      if(response.statusCode == 200 || response.statusCode == 201){
        print(response.body);
      }
      else{
        print(response.statusCode);
      }
  }
}