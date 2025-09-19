import 'dart:math';

int sumAscii(String text) {
  int total = 0;

  for (var charCode in text.runes) {
    total += charCode;
  }

  return total;
}

int sumRecord(dynamic record) {
  return switch (record) {
    (var first, var second) => sumNested(first) + sumNested(second),


    (first: var f, second: var s) => sumNested(f) + sumNested(s),


    _ => 0,
  };
}


int sumList(List<dynamic> items) {
  int total = 0;

  for (var item in items) {
    total += sumNested(item);
  }

  return total;
}


int sumNested(dynamic obj) {
  return switch (obj) {
  // Numbers
    int n => n,
    double d => d.floor(),

    String s => sumAscii(s),


    List<dynamic> list => sumList(list),
    Map<dynamic, dynamic> map =>
        map.values.fold(0, (total, value) => total + sumNested(value)),

    (var _, var _) || (first: var _, second: var _) => sumRecord(obj),

    _ => 0,
  };
}
