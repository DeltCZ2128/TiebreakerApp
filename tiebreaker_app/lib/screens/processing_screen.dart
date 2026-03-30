import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import 'result_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String decision;
  const ProcessingScreen({required this.decision, super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);

      await ds.analyzeDecision(widget.decision);

      if (mounted) {
        if (ds.errorMessage == null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ResultsScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${ds.errorMessage}'),
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.pop(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Catppuccin Mocha Colors
    const Color mochaBase = Color(0xFF2E1E20);
    const Color mochaText = Color(0xFFF4CDD3);
    const Color mochaSubtext = Color(0xB6DEBABB);
    const Color mochaBlue = Color(0xFFFA8989);

    return Scaffold(
      backgroundColor: mochaBase,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(mochaBlue),
                strokeWidth: 3,
              ),
              const SizedBox(height: 48),
              Text(
                'Analyzing your decision...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: mochaText,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Comparing options and calculating the best path forward.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: mochaSubtext,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}