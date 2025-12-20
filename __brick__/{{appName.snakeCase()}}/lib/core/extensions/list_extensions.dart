extension ListExtensions<T> on List<T> {
  bool containsAll(List<T> list) {
    return list.every(contains);
  }
}
