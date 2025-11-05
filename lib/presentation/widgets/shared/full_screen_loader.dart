import 'package:flutter/material.dart';

class FullscreenLoader extends StatelessWidget {
  const FullscreenLoader({super.key});

  Stream<String> getLoadingMessages() {
    final messages = <String>[
      'Estableciendo elementos de conexión...',
      'Conectando a la Api de The Movie DB...',
      'Obteniendo las peliculas que actualmente se proyectan',
      'obteniendo las peliculas en tendencia...',
      'Obteniendo las mejores peliculas mexicanas'
      'Todo listo'
    ];
    return Stream.periodic(const Duration(milliseconds: 3000), (step) {
      return messages[step];
    }).take(messages.length);
  }


  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Cinemapedia - 220308'),
        const SizedBox(height: 10),
        const CircularProgressIndicator(strokeWidth: 4,),
        const SizedBox(height: 10),
        StreamBuilder(
          stream : getLoadingMessages(),
          builder: (context, snapshot) {
            if(!snapshot.hasData) {
              return const Text('Cargando...');
            }
            return Text(snapshot.data!);
          },
        )
      ],
    ),);
  }
}