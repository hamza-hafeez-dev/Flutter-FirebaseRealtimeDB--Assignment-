class AsyncProgramming {
  Future<String> getUsername() async {
    await Future.delayed(Duration(seconds: 2));
    return "AK";
  }
  Stream<String> getUsernameUpdates() async* {
    for (int i = 0; i < 5; i++) {
      await Future.delayed(Duration(seconds: 1));
      yield "AK $i";
    }

  }

  Future<void> main() async {
    var username = await getUsername();
    getUsernameUpdates().listen((username) {
      print(username);
    });

  }
}
