import 'package:flutter/material.dart';

import 'contato.dart';
import 'contato_controller.dart';

class Formulario extends StatefulWidget {
  final Contato? contato;

  const Formulario({super.key, this.contato});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  TextEditingController nomeCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController telefoneCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    nomeCtrl = TextEditingController(text: widget.contato?.nome ?? '');
    emailCtrl = TextEditingController(text: widget.contato?.email ?? '');
    telefoneCtrl = TextEditingController(text: widget.contato?.telefone ?? '');
  }

  @override
  void dispose() {
    nomeCtrl.dispose();
    emailCtrl.dispose();
    telefoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool editando = widget.contato != null;

    return Scaffold(
      // Título dinâmico: se tem contato, é edição. Se não, é novo.
      appBar: AppBar(title: Text(editando ? "Editar Contato" : "Novo Contato")),

      // SingleChildScrollView permite que a tela role quando o teclado aparece
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch, // Estica os elementos até as bordas
          children: [
            // Um ícone grande no topo para dar um charme
            const Icon(Icons.contact_phone, size: 80, color: Colors.green),
            const SizedBox(height: 30), // Espaçamento
            // Campo NOME
            TextField(
              controller: nomeCtrl,
              textCapitalization: TextCapitalization
                  .words, // Primeira letra maiúscula automático
              decoration: InputDecoration(
                labelText: 'Nome',
                prefixIcon: const Icon(Icons.person), // Ícone dentro do campo
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15), // Borda arredondada
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Campo EMAIL
            TextField(
              controller: emailCtrl,
              keyboardType:
                  TextInputType.emailAddress, // Chama o teclado com o "@" fácil
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Campo TELEFONE
            TextField(
              controller: telefoneCtrl,
              keyboardType: TextInputType.phone, // Chama o teclado numérico
              decoration: InputDecoration(
                labelText: 'Telefone',
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Botão GRAVAR
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700, // Cor de fundo
                foregroundColor: Colors.white, // Cor do texto/ícone
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 2,
              ),
              onPressed: () {
                if ((nomeCtrl.text.isNotEmpty) && (emailCtrl.text.isNotEmpty)) {
                  if (editando) {
                    // Lógica de edição que já estava funcionando
                    widget.contato!.nome = nomeCtrl.text;
                    widget.contato!.email = emailCtrl.text;
                    widget.contato!.telefone = telefoneCtrl.text;

                    int index = ContatoController.lista.indexOf(
                      widget.contato!,
                    );
                    ContatoController.editar(index, widget.contato!);
                  } else {
                    // Lógica de inclusão
                    ContatoController.incluir(
                      Contato(
                        nome: nomeCtrl.text,
                        email: emailCtrl.text,
                        telefone: telefoneCtrl.text,
                      ),
                    );
                  }

                  Navigator.pop(context);
                }
              },
              icon: const Icon(Icons.save),
              label: const Text(
                "Gravar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
