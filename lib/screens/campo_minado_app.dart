import 'package:campominado/components/campo_widget.dart';
import 'package:campominado/components/resultado_widget.dart';
import 'package:campominado/components/tabuleiro_widget.dart';
import 'package:campominado/models/campo.dart';
import 'package:campominado/models/explosao_exception.dart';
import 'package:campominado/models/tabuleiro.dart';
import 'package:flutter/material.dart';

class CampoMinadoApp extends StatelessWidget {
  void _reiniciar() {}
  void _abrir(Campo c) {}
  void _alternarMarcacao(Campo c) {}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: ResultadoWidget(
          venceu: true,
          onReiniciar: _reiniciar,
        ),
        body: Container(
            child: TabuleiroWidget(
          tabuleiro: Tabuleiro(
            linhas: 15,
            colunas: 15,
            qtdeBombas: 10,
          ),
          onAbrir: _abrir,
          onAlternarMarcacao: _alternarMarcacao,
        )),
      ),
    );
  }
}
