
import 'package:flutter/material.dart';

void main() {
  runApp(const TeatroApp());
}

class TeatroApp extends StatelessWidget {
  const TeatroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema Teatral',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const TelaPecas(),
    );
  }
}

class Peca {
  String nome;
  String diretor;
  String genero;

  Peca({
    required this.nome,
    required this.diretor,
    required this.genero,
  });
}

class TelaPecas extends StatefulWidget {
  const TelaPecas({super.key});

  @override
  State<TelaPecas> createState() => _TelaPecasState();
}

class _TelaPecasState extends State<TelaPecas> {
  final List<Peca> pecas = [];

  Future<void> abrirFormulario({Peca? peca}) async {
    final resultado = await Navigator.push<Peca>(
      context,
      MaterialPageRoute(
        builder: (context) => TelaFormulario(peca: peca),
      ),
    );

    if (resultado != null) {
      setState(() {
        if (peca == null) {
          pecas.add(resultado);
        } else {
          peca.nome = resultado.nome;
          peca.diretor = resultado.diretor;
          peca.genero = resultado.genero;
        }
      });
    }
  }

  void excluirPeca(Peca peca) {
    setState(() {
      pecas.remove(peca);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Peça excluída com sucesso!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema Teatral'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: pecas.isEmpty
          ? const Center(
        child: Text('Nenhuma peça cadastrada'),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pecas.length,
        itemBuilder: (context, index) {
          final peca = pecas[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(
                Icons.theater_comedy,
                color: Colors.deepPurple,
              ),
              title: Text(
                peca.nome,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Diretor: ${peca.diretor}\n'
                    'Gênero: ${peca.genero}',
              ),
              isThreeLine: true,
              onTap: () => abrirFormulario(peca: peca),
              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () => excluirPeca(peca),
              ),
            ),
          );
        },
      ),
    );
  }
}

class TelaFormulario extends StatefulWidget {
  final Peca? peca;

  const TelaFormulario({super.key, this.peca});

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController nomeController;
  late TextEditingController diretorController;
  late TextEditingController generoController;

  @override
  void initState() {
    super.initState();

    nomeController = TextEditingController(
      text: widget.peca?.nome ?? '',
    );

    diretorController = TextEditingController(
      text: widget.peca?.diretor ?? '',
    );

    generoController = TextEditingController(
      text: widget.peca?.genero ?? '',
    );
  }

  void salvar() {
    if (formKey.currentState!.validate()) {
      final peca = Peca(
        nome: nomeController.text.trim(),
        diretor: diretorController.text.trim(),
        genero: generoController.text.trim(),
      );

      Navigator.pop(context, peca);
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    diretorController.dispose();
    generoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.peca != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar Peça' : 'Cadastrar Peça'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome da peça',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe o nome da peça';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: diretorController,
                decoration: const InputDecoration(
                  labelText: 'Diretor',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe o diretor';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: generoController,
                decoration: const InputDecoration(
                  labelText: 'Gênero',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe o gênero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: salvar,
                  child: Text(
                    editando ? 'Salvar Alterações' : 'Cadastrar Peça',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
