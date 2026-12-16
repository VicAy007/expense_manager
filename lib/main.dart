import 'package:material_ui/material_ui.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

import 'providers/expense_provider.dart';
import 'screens/category_management_screen.dart';
import 'screens/home_screen.dart';
import 'screens/tag_management_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();

  runApp(MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;

  const MyApp({super.key, required this.localStorage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ExpenseProvider(localStorage)),
      ],
      child: MaterialApp(
        title: 'Suivi des Dépenses',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) =>
              HomeScreen(), // Point d'entrée principal, HomeScreen
          '/manage_categories': (context) =>
              CategoryManagementScreen(), // Route pour gérer les catégories
          '/manage_tags': (context) =>
              TagManagementScreen(), // Route pour gérer les étiquettes
        },
        // 'home:' supprimé puisque 'initialRoute' est utilisé pour définir la route d'accueil
      ),
    );
  }
}
