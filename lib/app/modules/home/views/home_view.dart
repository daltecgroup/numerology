import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Numerology'), centerTitle: true),
      body: Obx(() {
        var results = controller.getAllResult(controller.sourceText.value);
        return Center(
          child: SizedBox(
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100),
                TextField(
                  controller: controller.textController,
                  onChanged: (value) => controller.sourceText(value),
                  decoration: InputDecoration(
                    label: Text('Keyword'),
                    suffixIcon: IconButton(
                      onPressed: () => controller.clearText(),

                      icon: Icon(Icons.clear),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                if (controller.sourceText.isNotEmpty) ...[
                  SelectableText(controller.sourceText.value.toUpperCase()),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          'Total Angka: ${controller.getWordTotalNumber(controller.sourceText.value)}',
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text('Jumlah Kata: ${controller.wordCount}'),
                      ),
                      Expanded(
                        child: Text(
                          'Jumlah Huruf: ${controller.charCount}',
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  if (results.isNotEmpty)
                    Column(
                      children: List.generate(results.length, (index) {
                        return Column(
                          children: [
                            Text(
                              results[index].word.toUpperCase(),
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 10),
                            ...results[index].listMakna.map(
                              (e) => Text('(${e.angka}) ${e.makna}'),
                            ),
                            SizedBox(height: 20),
                          ],
                        );
                      }),
                    ),
                ],
              ],
            ),
          ),
        );
      }),
    );
  }
}
