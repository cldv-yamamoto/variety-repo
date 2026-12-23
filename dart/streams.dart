Stream<int> countdown(int from) async* {
  for (var i = from; i >= 0; i--) {
    await Future.delayed(const Duration(milliseconds: 200));
    yield i;
  }
}

Future<void> main() async {
  await for (final n in countdown(5).where((n) => n != 3)) {
    print(n == 0 ? '🚀 Lift off!' : n);
  }
}
