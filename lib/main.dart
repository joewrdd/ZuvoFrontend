import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:giphy_get/l10n.dart';
import 'package:zuvo/firebase_options.dart';
import 'package:zuvo/ui/main/splash/wrapper.dart';
import '../bin/general_bindings.dart';
import '../routes/app_routes.dart';
import '../utils/theme/theme.dart';
import '../utils/local_storage/storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load();
  await GetStorage.init();
  await LocalStorage.init('zuvo_storage');
  GiphyGetUILocalizations.delegate;

  runApp(const RootApp());
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,
      home: const SplashWrapper(),
    );
  }
}
