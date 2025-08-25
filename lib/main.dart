import 'package:flutter/material.dart';
import 'funcoes.dart';

void main() {
  runApp(const MyApp());
}

class Produto {
  final String codigo;
  final String descricao;
  int quantidade;

  Produto({required this.codigo, required this.descricao, this.quantidade = 0});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digitar Pedidos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 2, 107, 25),
        ),
      ),
      home: const MyHomePage(title: 'Pedidos'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Produto> produtos = [
    Produto(codigo: '387093', descricao: 'BEBIDA LACTEA SACO MORANGO 900G'),
    Produto(codigo: '334173', descricao: 'QUEIJO DE MUSSARELA ZERO LACTOSE'),
    Produto(codigo: '259574', descricao: 'QUEIJO COALHO BRANCO TRAD. BARR'),
    Produto(codigo: '259575', descricao: 'MINAS FRESCAL'),
    Produto(codigo: '259581', descricao: 'RICOTA FRESCA'),
    Produto(codigo: '259582', descricao: 'QUEIJO DE COALHO LIGHT'),
    Produto(codigo: '259583', descricao: 'QUEIJO DE COALHO ZERO LACTOSE'),
    Produto(
      codigo: '452172',
      descricao: 'QUEIJO PRATO BARRA / BARRINHA LANCHE',
    ),
    Produto(codigo: '334174', descricao: 'MINAS FRESCAL ZERO LACTOSE'),
    Produto(codigo: '259584', descricao: 'MANTEIGA DA TERRA COM SAL 300 G.'),
    Produto(
      codigo: '259585',
      descricao: 'MANTEIGA DE PRIMEIRA QUALIDADE 200 G.',
    ),
    Produto(
      codigo: '357689',
      descricao: 'MANTEIGA DE PRIMEIRA QUALIDADE 500 G.',
    ),
    Produto(
      codigo: '452171',
      descricao: 'MANTEIGA P. QUALID. 200G. ZERO LACTOSE',
    ),
    Produto(codigo: '259587', descricao: 'NATA POTE 200 G.'),
    Produto(codigo: '259588', descricao: 'Creme de Leite Pasteurizado 300ml'),
    Produto(codigo: '384773', descricao: 'Requeijão Cremoso Zero Lactose 200g'),
    Produto(codigo: '387097', descricao: 'Requeijão Cremoso 200g'),
    Produto(codigo: '477055', descricao: 'Mussarela fatiado zero lactose'),
    Produto(
      codigo: '479950',
      descricao: 'DOCE DE LEITE VALE DO LEITE 410G CLASSICO',
    ),
    Produto(
      codigo: '479951',
      descricao: 'QUEIJO PRATO FATIADO VALE DO LEITE 150G',
    ),
    Produto(
      codigo: '479952',
      descricao: 'QUEIJO MUSSARELA FATIADO 150G VALE DO LEITE',
    ),
    Produto(
      codigo: '479953',
      descricao: 'REQUEIJÃO CULINARIO BISNAGA 1,8 KG VALE DO LEITE',
    ),
    Produto(codigo: '479954', descricao: 'REQUEIJÃO BISNAGA 1,8KG CHEDDAR'),
    Produto(
      codigo: '479964',
      descricao: 'MUSSARELA TRADICIONAL VALE DO LEITE BARRA GRANDE',
    ),
    Produto(
      codigo: '479966',
      descricao: 'MUSSARELA PROCESSADO VALE DO LEITE BARRA GRANDE',
    ),
    Produto(codigo: '479967', descricao: 'QUEIJO COALHO MINI BARRINHA 250G'),
  ];

  String nomeLoja = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Nome da Loja',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  nomeLoja = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('CÓDIGO')),
                      DataColumn(label: Text('DESCRIÇÃO')),
                      DataColumn(label: Text('PEDIDOS')),
                    ],
                    rows: produtos.map((produto) {
                      return DataRow(
                        cells: [
                          DataCell(Text(produto.codigo)),
                          DataCell(Text(produto.descricao)),
                          DataCell(
                            SizedBox(
                              width: 60,
                              child: TextFormField(
                                initialValue: produto.quantidade > 0
                                    ? produto.quantidade.toString()
                                    : '',
                                keyboardType: TextInputType.number,
                                onChanged: (value) {
                                  setState(() {
                                    produto.quantidade =
                                        int.tryParse(value) ?? 0;
                                  });
                                },
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 6,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          String pedidosJson = gerarPedidosJSON(nomeLoja, produtos);
          //print(pedidosJson);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Pedido Enviado')));
        },
        tooltip: 'Lançar Pedidos',
        child: const Icon(Icons.add),
      ),
    );
  }
}
