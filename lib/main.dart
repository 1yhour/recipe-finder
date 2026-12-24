import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/favorites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await favorites.load();
  runApp(const RecipeApp());
}
