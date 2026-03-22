import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the home feed is in "reading mode" (user flipped past landing page).
/// When true, the main bottom navigation bar should be hidden.
final homeReadingModeProvider = StateProvider<bool>((ref) => false);
