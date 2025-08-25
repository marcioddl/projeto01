import 'dart:convert';
import 'main.dart';

String gerarPedidosJSON(String nomeLoja, List<Produto> produtos) {
  final listaProdutos = produtos
      .map(
        (p) => {
          'codigo': p.codigo,
          'descricao': p.descricao,
          'quantidade': p.quantidade,
        },
      )
      .toList();

  final mapa = {'loja': nomeLoja, 'produtos': listaProdutos};

  return jsonEncode(mapa);
}
