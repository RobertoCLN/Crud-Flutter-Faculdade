import 'contato.dart';

class ContatoController {
  static List<Contato> lista = [];

  static void incluir(Contato c) {
    lista.add(c);
  }

  static void editar(int index, Contato c) {
    lista[index] = c;
  }

  static void excluir(Contato c) {
    lista.remove(c);
  }

  static List<Contato> listar() {
    return lista;
  }
}
