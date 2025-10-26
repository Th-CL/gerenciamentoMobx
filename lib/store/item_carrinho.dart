import 'package:mobx/mobx.dart';

// ✅ PASSO 3: Parte obrigatória para arquivo gerado
part 'item_carrinho.g.dart';

// ✅ PASSO 3: Classe principal que usa mixin gerado
class ItemCarrinho = ItemCarrinhoBase with _$ItemCarrinho;

// ✅ PASSO 3: Classe abstrata com Store
abstract class ItemCarrinhoBase with Store {
  
  // ✅ PASSO 3: Observable - variável observada por mudanças
  @observable
  int valorContador = 0;

  // ✅ PASSO 3: Action - função que modifica observables
  @action
  void adicionaItem() {
    valorContador++; // Increment action
  }

  // ✅ PASSO 3: Action - função que modifica observables
  @action
  void removerItem() {
    if (valorContador > 0) {
      valorContador--; // Decrement action
    }
  }
}

// ✅ PASSO 3: Instância global da store
final ItemCarrinho itemCarrinho = ItemCarrinho();