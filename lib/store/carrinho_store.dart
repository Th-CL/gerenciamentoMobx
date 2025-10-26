import 'package:mobx/mobx.dart';
import 'package:panucci_delivery/models/item.dart';

// Arquivo que será gerado pelo MobX
part 'carrinho_store.g.dart';

// Esta é a classe que une tudo e nos permite utilizar o MobX
class CarrinhoStore = _CarrinhoStore with _$CarrinhoStore;

// Esta é a Store principal
abstract class _CarrinhoStore with Store {
  
  // Observable Map - cada item tem sua própria quantidade
  @observable
  ObservableMap<Item, int> itens = ObservableMap<Item, int>();

  // Computed - calcula o total de itens automaticamente
  @computed
  int get quantidadeItens {
    return itens.values.fold(0, (total, quantidade) => total + quantidade);
  }

  // Computed - calcula o valor total do carrinho
  @computed
  double get valorTotal {
    double total = 0.0;
    // Usando itens.entries para garantir que o MobX rastreie a dependência
    for (var entry in itens.entries) {
      total += entry.key.preco * entry.value;
    }
    return total;
  }

  // Ação para adicionar um item específico ao carrinho
  @action
  void adicionarItem(Item item) {
    if (itens.containsKey(item)) {
      itens[item] = itens[item]! + 1;
    } else {
      itens[item] = 1;
    }
    print('Item adicionado: ${item.nome}, Quantidade: ${itens[item]}, Valor: ${item.preco}');
  }

  // Ação para remover um item específico do carrinho
  @action
  void removerItem(Item item) {
    if (itens.containsKey(item) && itens[item]! > 0) {
      if (itens[item] == 1) {
        itens.remove(item);
      } else {
        itens[item] = itens[item]! - 1;
      }
      print('Item removido: ${item.nome}');
    }
  }

  // Ação para limpar o carrinho (bônus - pode ser útil)
  @action
  void limparCarrinho() {
    itens.clear();
  }

  // Método para obter a quantidade de um item específico
  int quantidadeDoItem(Item item) {
    return itens[item] ?? 0;
  }
}