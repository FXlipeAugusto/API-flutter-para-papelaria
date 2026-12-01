import 'dart:convert';
import 'package:flutter/material.dart';
import 'cadastro_produto_page.dart';
import 'material.dart';
import 'services/material_service.dart';

final List<Produto> produtos = [];

class ProdutoPage extends StatefulWidget {
  const ProdutoPage({super.key});

  @override
  State<ProdutoPage> createState() => _ProdutoPageState();
}

class _ProdutoPageState extends State<ProdutoPage> {
  @override
  void initState(){
    super.initState();
    carregarProdutos();
  }

  void _mostrarErro(String mensagem) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem), backgroundColor: Colors.red),
    );
  }

  bool _ok(int status) => status >= 200 && status < 300;

  // GET /materiais -> lista de produtos
  Future<void> carregarProdutos() async {
    try {
      final resposta = await MaterialService.listarMateriais();
      debugPrint('GET status: ${resposta.statusCode}');
      if (!_ok(resposta.statusCode)) {
        _mostrarErro('Erro ao listar (status ${resposta.statusCode})');
        return;
      }
      final dados = jsonDecode(resposta.body);
      final lista = (dados is List ? dados : dados['response']) as List;
      final convertidos = lista
          .map((item) => Produto.fromJson(item as Map<String, dynamic>))
          .toList();
      if (!mounted) return;
      setState(() {
        produtos.clear();
        produtos.addAll(convertidos);
      });
    } catch (e) {
      _mostrarErro('Falha ao conectar com a API: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Papelaria'),
      ),
      body: ListView.builder(
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final produto = produtos[index];
          return ListTile(
            onTap: () async {
              final produtoEditado = await Navigator.push<Produto>(
                context,
                MaterialPageRoute(
                  builder: (context) => CadastroProdutoPage(produto: produto),
                ),
              );

              if (produtoEditado != null && mounted) {
                try {
                  final resposta = await MaterialService.atualizarMaterial(
                      produto.id!, produtoEditado.toJson());
                  debugPrint('PUT status: ${resposta.statusCode}');
                  if (_ok(resposta.statusCode)) {
                    await carregarProdutos();
                  } else {
                    _mostrarErro(
                        'Erro ao atualizar (status ${resposta.statusCode})');
                  }
                } catch (e) {
                  _mostrarErro('Falha ao conectar com a API: $e');
                }
              }
            },
            leading: const Icon(Icons.edit),
            title: Text(produto.nome),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Marca: ${produto.marca}'),
                Text('Estoque: ${produto.estoque}'),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.orange),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Excluir produto?'),
                    content: Text('${produto.nome} - ${produto.marca}'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.pop(context); // fecha a confirmação
                          try {
                            final resposta =
                            await MaterialService.excluirMaterial(produto.id!);
                            debugPrint('DELETE status: ${resposta.statusCode}');
                            if (_ok(resposta.statusCode)) {
                              await carregarProdutos();
                            } else {
                              _mostrarErro(
                                  'Erro ao excluir (status ${resposta.statusCode})');
                            }
                          } catch (e) {
                            _mostrarErro('Falha ao conectar com a API: $e');
                          }
                        },
                        child: const Text('Excluir'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final novoProduto = await Navigator.push<Produto>(
            context,
            MaterialPageRoute(
              builder: (context) => const CadastroProdutoPage(),
            ),
          );

          if (novoProduto != null) {
            try {
              final resposta =
              await MaterialService.cadastrarMaterial(novoProduto.toJson());
              debugPrint('POST status: ${resposta.statusCode}');
              if (_ok(resposta.statusCode)) {
                await carregarProdutos();
              } else {
                _mostrarErro('Erro ao cadastrar (status ${resposta.statusCode})');
              }
            } catch (e) {
              _mostrarErro('Falha ao conectar com a API: $e');
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProdutoPage(),
    ),
  );
}
