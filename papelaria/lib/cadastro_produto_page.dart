import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'material.dart';

class CadastroProdutoPage extends StatefulWidget {
  final Produto? produto;
  const CadastroProdutoPage({super.key, this.produto});

  @override
  State<CadastroProdutoPage> createState() {
    return _CadastroProdutoPageState();
  }
}

class _CadastroProdutoPageState extends State<CadastroProdutoPage> {
  final nomeController = TextEditingController();
  final marcaController = TextEditingController();
  final estoqueController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.produto != null) {
      nomeController.text = widget.produto!.nome;
      marcaController.text = widget.produto!.marca;
      estoqueController.text = widget.produto!.estoque.toString();
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    marcaController.dispose();
    estoqueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.produto == null ? 'Cadastrar produto' : 'Editar produto',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: marcaController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Marca',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: estoqueController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Estoque',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final nome = nomeController.text.trim();
                final marca = marcaController.text.trim();
                final estoque = int.tryParse(estoqueController.text.trim());

                if (nome.isEmpty || marca.isEmpty || estoque == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Preencha todos os campos'),
                    ),
                  );
                  return;
                }

                Navigator.pop(
                  context,
                  Produto(nome: nome, marca: marca, estoque: estoque),
                );
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
