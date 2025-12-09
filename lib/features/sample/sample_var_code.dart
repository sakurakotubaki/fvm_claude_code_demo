/// Sample code with var variables to test lint
class SampleVarCode {
  void processData() {
    var name = 'Claude';
    var count = 10;
    var items = <String>['apple', 'banana', 'orange'];

    for (var i = 0; i < count; i++) {
      var message = 'Hello, $name! Item $i';
      print(message);
    }

    var total = items.length;
    print('Total items: $total');
  }

  String getMessage() {
    var result = 'This is a test message';
    return result;
  }
}
