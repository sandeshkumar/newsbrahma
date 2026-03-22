import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'bootstrap.dart';
import 'app.dart';
import 'core/utils/app_provider_observer.dart';

void main() async {
  await bootstrap();

  runApp(
    ProviderScope(
      observers: [AppProviderObserver()],
      child: const NewsBrahmaApp(),
    ),
  );
}
