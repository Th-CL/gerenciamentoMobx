import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:panucci_delivery/models/item.dart';
import 'package:panucci_delivery/store/carrinho_store.dart';
import 'package:provider/provider.dart';

// ✅ PASSO 1: Transformado em StatelessWidget
class Contador extends StatelessWidget {
  final Item item; // Adicionando o item como parâmetro obrigatório
  
  const Contador({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
    // ✅ PASSO 4: Usando Observer para observar mudanças na store
    return Observer(
      builder: (context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            borderRadius: BorderRadius.circular(20),
            // ✅ PASSO 4: Usando actions da store passando o item específico
            onTap: () => carrinhoStore.removerItem(item),
            child: const Icon(Icons.remove_circle_outline, size: 20),
          ),
          Text(
            // ✅ PASSO 4: Mostrando a quantidade específica deste item
            carrinhoStore.quantidadeDoItem(item).toString(),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            // ✅ PASSO 4: Usando actions da store passando o item específico
            onTap: () => carrinhoStore.adicionarItem(item),
            child: const Icon(Icons.add_circle_outline, size: 20),
          ),
        ],
      ),
    );
  }
}
