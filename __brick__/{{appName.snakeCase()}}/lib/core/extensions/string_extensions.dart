extension StringExtensions on String {
  String get capitalized =>
      isNotEmpty ? '${substring(0, 1).toUpperCase()}${substring(1)}' : '';
}
