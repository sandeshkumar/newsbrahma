extension NumX on num {
  String get compact {
    if (this >= 1000000) return '${(this / 1000000).toStringAsFixed(1)}M';
    if (this >= 1000) return '${(this / 1000).toStringAsFixed(1)}K';
    return toString();
  }

  String get readingTime {
    final minutes = (this / 60).ceil();
    if (minutes < 1) return '< 1 min read';
    return '$minutes min read';
  }
}
