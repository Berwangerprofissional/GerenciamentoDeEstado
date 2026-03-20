import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'state/provider/counter_provider.dart';
import 'presentation/pages/provider_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProductProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ProviderPage(),
    );
  }
}

// void main() {
//   runApp(
//     ProviderScope(
//       child: provider.ChangeNotifierProvider(
//         create: (_) => CounterProvider(),
//         child: const MyApp(),
//       ),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'State Management Patterns',
//       home: const HomePage(),
//     );
//   }
// }