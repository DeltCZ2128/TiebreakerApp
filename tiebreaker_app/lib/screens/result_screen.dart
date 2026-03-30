import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    // Red Palette (Matches your main.dart)
    const Color redBase = Color(0xFF1E0E0E);
    const Color redText = Color(0xFFF2E9E9);
    const Color redSubtext = Color(0xFFE0C1C1);
    const Color redPrimary = Color(0xFFF38BA8); // Vibrant Red
    const Color redAccent = Color(0xFFF5E0DC);  // Rosewater
    const Color redSurface = Color(0xFF311D1D);
    const Color redCrust = Color(0xFF110505);

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Results')),
        body: const Center(child: Text('No results available.')),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ANALYSIS'),
          bottom: TabBar(
            indicatorColor: redPrimary,
            indicatorWeight: 3,
            labelColor: redPrimary,
            unselectedLabelColor: redSubtext,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
              fontSize: 12,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 12,
            ),
            tabs: const [
              Tab(
                text: 'PROS/CONS',
                icon: Icon(Icons.thumbs_up_down_outlined),
                iconMargin: EdgeInsets.only(bottom: 4),
              ),
              Tab(
                text: 'VERSUS',
                icon: Icon(Icons.compare_arrows_rounded),
                iconMargin: EdgeInsets.only(bottom: 4),
              ),
              Tab(
                text: 'SWOT',
                icon: Icon(Icons.analytics_outlined),
                iconMargin: EdgeInsets.only(bottom: 4),
              ),
            ],
          ),
        ),
        body: Container(
          color: redBase,
          child: TabBarView(
            children: [
              _buildMarkdownTab(context, result.prosAndCons),
              _buildMarkdownTab(context, result.comparisonTable),
              _buildMarkdownTab(context, result.swotAnalysis),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
          backgroundColor: redPrimary,
          foregroundColor: redCrust,
          icon: const Icon(Icons.refresh),
          label: const Text('NEW DECISION', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildMarkdownTab(BuildContext context, String data) {
    const Color redBase = Color(0xFF1E0E0E);
    const Color redText = Color(0xFFF2E9E9);
    const Color redSubtext = Color(0xFFE0C1C1);
    const Color redPrimary = Color(0xFFF38BA8);
    const Color redAccent = Color(0xFFF5E0DC);
    const Color redSurface = Color(0xFF311D1D);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: redSurface,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Markdown(
            data: data,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            styleSheet: MarkdownStyleSheet(
              h1: const TextStyle(color: redAccent, fontWeight: FontWeight.bold, fontSize: 24),
              h2: const TextStyle(color: redAccent, fontWeight: FontWeight.bold, fontSize: 20),
              p: const TextStyle(color: redText, fontSize: 16, height: 1.5),
              listBullet: const TextStyle(color: redPrimary),
              tableBorder: TableBorder.all(color: redBase, width: 1),
              tableHead: const TextStyle(fontWeight: FontWeight.bold, color: redAccent),
              tableBody: const TextStyle(color: redSubtext),
              blockquote: const TextStyle(color: redSubtext),
              blockquoteDecoration: BoxDecoration(
                color: redBase,
                borderRadius: BorderRadius.circular(4),
              ),
              code: const TextStyle(backgroundColor: Colors.transparent, color: redPrimary),
            ),
          ),
        ),
      ),
    );
  }
}