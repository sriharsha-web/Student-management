import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/student_provider.dart';

class ResultsTab extends StatelessWidget {
  const ResultsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();
    final results = provider.results;
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (results.isEmpty) {
      return const Center(child: Text('No results available'));
    }
    final total = results.fold<double>(0, (sum, r) => sum + r.marks);
    final maxTotal = results.fold<double>(0, (sum, r) => sum + r.maxMarks);
    final percentage = maxTotal == 0 ? 0.0 : (total / maxTotal * 100.0);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text('Overall: ${percentage.toStringAsFixed(1)}%'),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: results.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final r = results[i];
              return ListTile(
                leading: const Icon(Icons.book_outlined),
                title: Text(r.subject),
                trailing: Text('${r.marks}/${r.maxMarks}'),
              );
            },
          ),
        ),
      ],
    );
  }
}


