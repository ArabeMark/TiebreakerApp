import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('CLASSIFIED CASE FILE'),
          bottom: const TabBar(
            indicatorColor: Color(0xFFC41E3A),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.find_in_page), text: 'Investigation'),
              Tab(icon: Icon(Icons.grid_on), text: 'Evidence'),
              Tab(icon: Icon(Icons.lightbulb_outline), text: 'Deduction'),
            ],
          ),
        ),
        body: Container(
          color: const Color(0xFFE5E5E5), // Slightly darker "folder" color
          child: TabBarView(
            children: [
              _buildMarkdownView(result?.prosAndCons ?? ''),
              _buildMarkdownView(result?.comparisonTable ?? ''),
              _buildMarkdownView(result?.swotAnalysis ?? ''),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMarkdownView(String content) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade400)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Markdown(
            data: content,
            styleSheet: MarkdownStyleSheet(
              p: const TextStyle(fontSize: 15, color: Colors.black87),
              h1: const TextStyle(color: Color(0xFF003366), fontWeight: FontWeight.bold),
              tableBorder: TableBorder.all(color: Colors.black26),
              tableHead: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFC41E3A)),
            ),
          ),
        ),
      ),
    );
  }
}