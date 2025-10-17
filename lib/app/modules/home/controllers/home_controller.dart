import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:numerology/app/data/abjad.dart';
import 'package:numerology/app/data/makna.dart';

class HomeController extends GetxController {
  late TextEditingController textController;

  var sourceText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    textController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }

  void clearText() {
    textController.clear();
    sourceText('');
  }

  int get wordCount {
    var temporary = sourceText.split(' ');
    var count = 0;

    for (var word in temporary) {
      if (word.isNotEmpty) count++;
    }
    return count;
  }

  int get charCount {
    var temporary = sourceText.split(' ');
    var count = 0;

    for (var word in temporary) {
      if (word.isNotEmpty) {
        for (var e in word.split('')) {
          if (GetUtils.isAlphabetOnly(e)) {
            count++;
          }
        }
      }
    }
    return count;
  }

  int getNumber(String text) {
    var result = abjad[text.toLowerCase()];
    return result ?? 0;
  }

  String? getMakna(int number) {
    var selectedMakna = makna[number];

    var result = selectedMakna != null ? selectedMakna['makna'] : null;
    return result;
  }

  String? getStatusMakna(int number) {
    var selectedMakna = makna[number];

    var result = selectedMakna != null ? selectedMakna['status'] : null;
    return result;
  }

  int getWordTotalNumber(String text) {
    // This single statement replaces the entire original function body.
    return text
        .toLowerCase()
        .split('')
        .where((char) => GetUtils.isAlphabetOnly(char))
        .fold(0, (sum, char) => sum + getNumber(char));
  }

  List<String> getWordList(String text) {
    var temporary = text.split(' ');
    var result = <String>[];
    for (var word in temporary) {
      if (word.isNotEmpty) {
        var newWord = '';
        for (var e in word.split('')) {
          if (GetUtils.isAlphabetOnly(e)) {
            newWord += e;
          }
        }
        if (newWord.isNotEmpty) {
          result.add(newWord);
        }
      }
    }
    return result;
  }

  MaknaItem? getSingleMaknaItem(int number) {
    var makna = getMakna(number);

    if (makna == null) return null;
    return MaknaItem(
      makna: makna,
      angka: number,
      status: getStatusMakna(number)!,
    );
  }

  ResultItem getSingleResult(String text) {
    var result = ResultItem(word: text.toLowerCase());

    var temp = getWordTotalNumber(text);

    if (temp < 10) {
      var item = getSingleMaknaItem(temp);
      if (item != null) {
        result.addListMakna(item);
      }
      return result;
    }

    var sumList = <int>[];
    sumList.add(temp);
    do {
      temp = temp
          .toString()
          .split('')
          .map(int.parse)
          .reduce((sum, digit) => sum + digit);
      sumList.add(temp);
    } while (temp > 9);

    print(sumList);

    var newSumList = <int>[];
    newSumList.assignAll(sumList);
    // pada setiap isi array, jika ada angka 732, pencarkan angka tersebut menjadi 700 30 dan 2, lalu inputkan ke newsumlist
    for (var number in sumList) {
      if (number >= 100) {
        var hundreds = (number ~/ 100) * 100;
        newSumList.add(hundreds);
        number -= hundreds;
      }
      if (number >= 10) {
        var tens = (number ~/ 10) * 10;
        newSumList.add(tens);
        number -= tens;
      }
      if (number > 0) {
        newSumList.add(number);
      }
    }

    newSumList = newSumList.toSet().toList(); // menghilangkan duplikat
    print(newSumList);
    return result;
  }

  List<ResultItem> getAllResult(String text) {
    var result = <ResultItem>[];

    var wordList = getWordList(text);

    for (var word in wordList) {
      result.add(getSingleResult(word));
    }

    return result;
  }
}

class ResultItem {
  final String word;
  List<MaknaItem> listMakna = [];

  ResultItem({required this.word});

  void addListMakna(MaknaItem item) {
    listMakna.add(item);
  }
}

class MaknaItem {
  final String makna, status;
  final int angka;

  MaknaItem({required this.makna, required this.angka, required this.status});
}
