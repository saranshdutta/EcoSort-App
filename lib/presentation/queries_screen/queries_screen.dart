import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/filter_bottom_sheet.dart';
import 'widgets/query_card_widget.dart';
import 'widgets/query_submission_modal.dart';
import '../../routes/app_routes.dart';

class QueriesScreen extends StatefulWidget {
  const QueriesScreen({super.key});

  @override
  State<QueriesScreen> createState() => _QueriesScreenState();
}

class _QueriesScreenState extends State<QueriesScreen> {
  final List<Map<String, String>> _queries = [
    {
      'id': '#Q-1042',
      'title': 'Plastic bin overflow at Main St.',
      'status': 'Open',
      'body': 'The plastic bin is completely full and spilling over. Needs immediate pickup.',
      'date': 'Oct 12, 2023',
    },
    {
      'id': '#Q-0988',
      'title': 'Damaged lid on Organic bin',
      'status': 'Resolved',
      'body': 'The lid mechanism is jammed and won\'t open automatically when approached.',
      'date': 'Sep 28, 2023',
    },
  ];

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => const FilterBottomSheet(),
    );
  }

  void _showNewQueryModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: QuerySubmissionModal(
          onSubmitted: (title, body) {
            setState(() {
              _queries.insert(0, {
                'id': '#Q-${(1000 + _queries.length * 42).toString()}',
                'title': title,
                'status': 'Open',
                'body': body,
                'date': 'Just Now',
              });
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Support Queries',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: _showFilterSheet,
            tooltip: 'Filter Queries',
          ),
        ],
      ),
      body: _queries.isEmpty
          ? const EmptyStateWidget()
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              itemCount: _queries.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final query = _queries[index];
                return QueryCardWidget(
                  id: query['id']!,
                  title: query['title']!,
                  status: query['status']!,
                  body: query['body']!,
                  date: query['date']!,
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showNewQueryModal,
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Query', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      bottomNavigationBar: const CustomBottomBar(currentRoute: AppRoutes.queries),
    );
  }
}
