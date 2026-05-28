import 'package:exemplo_list_crud/contato_controller.dart';
import 'package:flutter/material.dart';

import 'formulario.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exemplo CRUD')),
      body: _construirLista(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Formulario()),
          ).then((_) {
            setState(() {});
          });
        },
        tooltip: 'Adicionar Contato',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _construirLista() {
    if (ContatoController.lista.isNotEmpty) {
      return ListView.builder(
        itemCount: ContatoController.lista.length,
        shrinkWrap: true,
        padding: const EdgeInsets.all(10),
        itemBuilder: (BuildContext context, int index) {
          final contato = ContatoController.lista[index];

          return Dismissible(
            key: UniqueKey(),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              setState(() {
                ContatoController.excluir(contato);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${contato.nome} foi removido!')),
              );
            },
            child: Card(
              elevation: 3, // Cria uma sombra, dando um efeito 3D
              margin: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 5,
              ), // Espaçamento entre os itens
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  15,
                ), // Bordas mais arredondadas e modernas
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ), // Dá um "respiro" interno no card
                // leading: É o que fica à esquerda. Vamos colocar um Avatar com a inicial do nome.
                leading: CircleAvatar(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  radius: 25,
                  child: Text(
                    contato.nome!.isNotEmpty
                        ? contato.nome![0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),

                title: Text(
                  contato.nome!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                subtitle: Text(
                  contato.email!,
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                // trailing: O que fica à direita. Vamos dar uma cor ao telefone.
                trailing: Text(
                  contato.telefone!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                    fontSize: 14,
                  ),
                ),

                // A ação de abrir a edição continua intacta
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Formulario(contato: contato),
                    ),
                  ).then((_) {
                    setState(() {});
                  });
                },
              ),
            ),
          );
        },
      );
    } else {
      return const Center(child: Text("Nenhum Contato cadastrado"));
    }
  }
}
