import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';
import 'core/providers/user_state_provider.dart';
import 'core/storage/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final Box<dynamic> box = await Hive.openBox<dynamic>('n8n_guide_box');

  runApp(
    ProviderScope(
      overrides: <Override>[
        storageProvider.overrideWithValue(LocalStorageService(box)),
      ],
      child: const N8nGuideApp(),
    ),
  );
}
