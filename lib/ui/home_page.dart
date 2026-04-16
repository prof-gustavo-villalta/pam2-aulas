import 'package:aula04/aulas/aula4_page.dart';
import 'package:aula04/aulas/aula5_page.dart';
import 'package:aula04/pages/catalogo_page.dart';
import 'package:flutter/material.dart';
import 'package:aula04/ui/contador_page.dart';

var pages = {
  'Contador': (context) { return const ContadorPage(); },
  'Catalogo': (context) { return const CatalogoPage(); },
  'Aula 4': (context) { return const Aula4Page(); },
  'Aula 5': (context) { return const Aula5Page(); },
};

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var catalogoButtons = pages.entries.map((e) {
      var title = Text(e.key);
      var child = title;
      void onPressed() { 
        Navigator.push(context, MaterialPageRoute(builder: e.value));
      }
      var button = ElevatedButton(onPressed: onPressed, child: child);

      return MapEntry(e.key, button);
    });

    var pagesEntries = catalogoButtons.toList();

    Card itemBuilder(context, index) {
              return Card(
                // In many cases, the key isn't mandatory
                key: ValueKey(pagesEntries[index]),
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: pagesEntries[index].value
                ),
              );
            }
    var catalogoListViewBuilder = ListView.builder(itemBuilder: itemBuilder, itemCount: pages.length,);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paginas'),
      ),
      body: catalogoListViewBuilder
      // body: Center(
      //   child: Column(
      //   children: [
          
      //   ],
      //     // children: [
      //     //   const Text('Bem-vindo ao Catálogo de Paginas!'),
      //     //   //...catalogoButtons
      //     //   ...catalogoListViewBuilder
      //     // ],
      // ),
    );
  }
}
