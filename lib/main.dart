import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AlignmentDemoApp(),
  ));
}

class AlignmentDemoApp extends StatefulWidget {
  const AlignmentDemoApp({super.key});

  @override
  State<AlignmentDemoApp> createState() => _AlignmentDemoAppState();
}

class _AlignmentDemoAppState extends State<AlignmentDemoApp> {
  int currentIndex = 0;

  static final List<Widget> boxes = [
    Container(width: 90, height: 90, color: const Color.fromARGB(255, 46, 60, 125)),
    Container(width: 80, height: 80, color: const Color.fromARGB(255, 67, 160, 158)),
    Container(width: 70, height: 70, color: const Color.fromARGB(255, 168, 187, 102)),
  ];

  late final List<Map<String, dynamic>> examples = [
    {
      'title': 'MainAxisAlignment.center (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceAround (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceBetween (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceEvenly (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.start (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.end (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.start (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.end (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.center (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.stretch (ROW)',
      'builder': (context) => Align(
        alignment: Alignment.center,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.center (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceAround (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceBetween (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.spaceEvenly (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.start (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'MainAxisAlignment.end (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.center (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.start (COLUMN)',
      'builder': (context) => Align(
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.end (COLUMN)',
      'builder': (context) => Align(
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: boxes,
        ),
      ),
    },
    {
      'title': 'CrossAxisAlignment.stretch (COLUMN)',
      'builder': (context) => Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: boxes,
        ),
      ),
    },
  ];

  void next() {
    setState(() {
      currentIndex = (currentIndex + 1) % examples.length;
    });
  }

  void previous() {
    setState(() {
      currentIndex = (currentIndex - 1 + examples.length) % examples.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final example = examples[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text("Fructoso ${example['title']}"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(141, 56, 82, 142),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox.expand(
          child: example['builder'](context),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24), // adds spacing above system nav
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: previous, child: const Text("Previous")),
              ElevatedButton(onPressed: next, child: const Text("Next")),
            ],
          ),
        ),
      ),
    );
  }
}
