
import 'Example2.dart';

class NumberToWords {
  static final List<String> belowTwenty = [
    "zero",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten",
    "eleven",
    "twelve",
    "thirteen",
    "fourteen",
    "fifteen",
    "sixteen",
    "seventeen",
    "eighteen",
    "nineteen"
  ];


  static final List<String> tens = [
    "twenty",
    "thirty",
    "forty",
    "fifty",
    "sixty",
    "seventy",
    "eighty",
    "ninety"
  ];


  static String convert(int number, {bool useHyphen = false}) {
    if (number == 0) return "zero";

    int millions = number ~/ 1000000;
    int thousands = (number % 1000000) ~/ 1000;
    int hundreds = number % 1000;

    String words = "";

    if (millions > 0) {
      words = "${convertBelowThousand(millions, useHyphen)} million";
    }


    if (thousands > 0) {
      words = words.isEmpty
          ? convertBelowThousand(thousands, useHyphen)
          : "$words ${convertBelowThousand(thousands, useHyphen)} thousand";
    }


    if (hundreds > 0) {
      words = words.isEmpty
          ? convertBelowThousand(hundreds, useHyphen)
          : "$words ${convertBelowThousand(hundreds, useHyphen)}";
    }

    return words.trim();
  }

  static String convertBelowThousand(int number, bool useHyphen) {
    int hundreds = number ~/ 100;
    int remainder = number % 100;

    String words = "";

    if (hundreds > 0) {
      words = "${belowTwenty[hundreds]} hundred";
      if (remainder > 0) words += " ";
    }

    if (remainder > 0) {
      words += convertBelowHundred(remainder, useHyphen);
    }

    return words;
  }

  static String convertBelowHundred(int number, bool useHyphen) {
    if (number < 20) return belowTwenty[number];

    int tenPlace = number ~/ 10;
    int unit = number % 10;

    String words = tens[tenPlace - 2]; // -2 because tens starts at 20

    if (unit > 0) {
      words += useHyphen ? "-${belowTwenty[unit]}" : " ${belowTwenty[unit]}";
    }

    return words;
  }
}

void main() {
  var sampleData = [
    1,
    [2, 3, 4],
    {'a': 5, 'b': ["ab", 7]},
    (8, "c"),
    {'c': (first: 10, second: ["xy", 12])},
    "z",
    13.5,
    [14, {'d': 15, 'e': (first: "p", second: 17)}]
  ];

  int total = sumNested(sampleData);
  print('Total sum: $total');


  Map<int, String> testCases = {
    0: "zero",
    6: "six",
    42: "forty two",
    123: "one hundred twenty three",
    900: "nine hundred",
    8379: "eight thousand three hundred seventy nine",
    1234567: "one million two hundred thirty four thousand five hundred sixty seven",
    1000000: "one million",
    999999999: "nine hundred ninety nine million nine hundred ninety nine thousand nine hundred ninety nine"
  };

  print("\nTesting NumberToWords:\n");

  testCases.forEach((input, expected) {
    String output = NumberToWords.convert(input);
    if (output == expected) {
      print("$input → $output ✔️");
    } else {
      print("$input → $output ❌ (expected: $expected)");
    }
  });


  print("\nExample with hyphen:");
  print("42 → ${NumberToWords.convert(42, useHyphen: true)}");
}
