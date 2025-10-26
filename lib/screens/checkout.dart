import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:panucci_delivery/store/carrinho_store.dart';
import 'package:provider/provider.dart';
import '../components/payment_method.dart';
import '../components/payment_total.dart';

class Checkout extends StatelessWidget {
  const Checkout({Key? key, required this.homeContext}) : super(key: key);
  final BuildContext homeContext;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomScrollView(
            slivers: <Widget>[
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    "Pedido",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              // Lista de itens do carrinho
              Observer(
                builder: (context) {
                  final carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
                  
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final itensLista = carrinhoStore.itens.entries.toList();
                        final entrada = itensLista[index];
                        final item = entrada.key;
                        final quantidade = entrada.value;
                        
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Container(
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
                                clipBehavior: Clip.hardEdge,
                                child: Image(
                                  width: 42,
                                  height: 42,
                                  image: AssetImage(item.uri),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 8.0),
                                        child: Text(
                                          item.nome, 
                                          style: const TextStyle(fontWeight: FontWeight.w600)
                                        ),
                                      ),
                                      Text("R\$ ${item.preco.toStringAsFixed(2)}"),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                "Qtd: $quantidade",
                                style: const TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: carrinhoStore.itens.length,
                    ),
                  );
                }
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    "Pagamento",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: PaymentMethod(),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    "Confirmar",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Observer(
                  builder: (context) {
                    final carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
                    return PaymentTotal(total: carrinhoStore.valorTotal);
                  }
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
                      onPressed: () {
                        // Finalizar pedido
                        final carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
                        carrinhoStore.limparCarrinho();
                        
                        // Mostrar mensagem de sucesso
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Pedido realizado com sucesso!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        
                        // Voltar para a tela home
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          foregroundColor: Colors.white,
                          backgroundColor: Theme.of(context).colorScheme.surfaceTint),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const <Widget>[
                            Padding(
                              padding: EdgeInsets.only(right: 8.0),
                              child: Icon(Icons.account_balance_wallet),
                            ),
                            Text(
                              "Pedir",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            )
                          ]),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
