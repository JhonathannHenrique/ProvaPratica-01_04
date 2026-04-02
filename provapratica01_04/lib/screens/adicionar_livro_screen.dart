import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/livro.dart';

class AdicionarLivroScreen extends StatefulWidget {
  @override
  _AdicionarLivroScreenState createState() => _AdicionarLivroScreenState();
}

class _AdicionarLivroScreenState extends State<AdicionarLivroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _autorController = TextEditingController();
  final _dataController = TextEditingController();
  final _resumoController = TextEditingController();

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      AppData().livrosLidos.insert(0, Livro(
        titulo: _tituloController.text,
        autor: _autorController.text,
        dataLeitura: _dataController.text,
        resumo: _resumoController.text,
      ));
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          behavior: SnackBarBehavior.floating,
          content: const Text('Livro adicionado com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _autorController.dispose();
    _dataController.dispose();
    _resumoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Livro', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(labelText: 'Título do Livro', prefixIcon: Icon(Icons.title)),
                validator: (val) => val == null || val.isEmpty ? 'Informe o título' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _autorController,
                decoration: const InputDecoration(labelText: 'Autor', prefixIcon: Icon(Icons.person_outline)),
                validator: (val) => val == null || val.isEmpty ? 'Informe o autor' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dataController,
                decoration: const InputDecoration(labelText: 'Data Finalização', prefixIcon: Icon(Icons.calendar_today)),
                validator: (val) => val == null || val.isEmpty ? 'Informe a data' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _resumoController,
                decoration: const InputDecoration(
                  labelText: 'Breve Resumo',
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                validator: (val) => val == null || val.isEmpty ? 'Informe um breve resumo' : null,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  child: const Text('Salvar Livro'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
