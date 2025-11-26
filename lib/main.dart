import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:giphy_get/l10n.dart';
import 'package:zuvo/firebase_options.dart';
import 'package:zuvo/ui/main/splash/wrapper.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../bin/general_bindings.dart';
import '../routes/app_routes.dart';
import '../utils/theme/theme.dart';
import '../utils/local_storage/storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'utils/handlers/payment_callback_handler.dart';
import 'utils/handlers/deep_link_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load();
  await GetStorage.init();
  await LocalStorage.init('zuvo_storage');

  HelperFunctions.initializeAvatarPath();

  GiphyGetUILocalizations.delegate;

  runApp(const RootApp());
}

class RootApp extends StatefulWidget {
  const RootApp({super.key});

  @override
  State<RootApp> createState() => _RootAppState();
}

class _RootAppState extends State<RootApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Initialize payment callback handler
    PaymentCallbackHandler.initialize();
    // Initialize deep link handler
    DeepLinkHandler.initialize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // App came back from background - check for payment completion
      PaymentCallbackHandler.handleAppResume();
      // Also handle deep link
      DeepLinkHandler.handleAppResume();
    }
  }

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
