// Roll Number: 2280142
// Name: Hafiz Abrar

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> sentences = [
      "this is a test this is",
      "hello hello world",
      "dart is fun fun fun",
    ];

    List<String> results = [];

    for (int i = 0; i < sentences.length; i++) {
      List<String> words = sentences[i].split(' ');
      Map<String, int> freq = {};
      for (String word in words) {
        freq[word] = (freq[word] ?? 0) + 1;
      }
      int maxFreq = freq.values.reduce((a, b) => a > b ? a : b);
      List<String> topWords = freq.entries
          .where((e) => e.value == maxFreq)
          .map((e) => e.key)
          .toList();
      results.add('$topWords (appears $maxFreq times in line ${i + 1})');
    }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Word Frequency')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: results
                .map((r) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(r, style: const TextStyle(fontSize: 18)),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
