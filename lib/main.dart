import 'package:flutter/material.dart';

void main() {
  runApp(const GlowQuotesApp());
}

class GlowQuotesApp extends StatelessWidget {
  const GlowQuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GlowQuoteScreen(),
    );
  }
}

class GlowQuoteScreen extends StatefulWidget {
  @override
  State<GlowQuoteScreen> createState() => _GlowQuoteScreenState();
}

class _GlowQuoteScreenState extends State<GlowQuoteScreen>
    with SingleTickerProviderStateMixin {
  final List<String> quotes = [
    "Believe you can and you're halfway there.",
    "Dream big. Start small. Act now.",
    "Turn your wounds into wisdom.",
    "Act as if what you do makes a difference. It does."
  ];

  late AnimationController _controller;
  late Animation<double> _glow;

  String currentQuote = "";

  @override
  void initState() {
    super.initState();
    currentQuote = quotes.first;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glow = Tween<double>(begin: 0.2, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void changeQuote() {
    setState(() {
      quotes.shuffle();
      currentQuote = quotes.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: GestureDetector(
          onTap: changeQuote,
          child: AnimatedBuilder(
            animation: _glow,
            builder: (context, child) {
              return Text(
                currentQuote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white.withOpacity(_glow.value),
                  shadows: [
                    Shadow(
                      blurRadius: 30 * _glow.value,
                      color: Colors.blueAccent,
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
