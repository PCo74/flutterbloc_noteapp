abstract class DomainRepo  {
  Future<List<String>> getDomainList();
}

class DomainRepoImpl implements DomainRepo {
  @override
  Future<List<String>> getDomainList() async {
    await Future.delayed(Duration(seconds: 1));
    return ["Domain 1", "Domain 2", "Domain 3"];
  }
}