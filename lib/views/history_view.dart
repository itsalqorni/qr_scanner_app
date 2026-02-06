import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/ticket.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ApiService _api = ApiService();
  List<Ticket> _tickets = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _refreshTickets();
  }

  Future<void> _refreshTickets() async {
    setState(() => _isLoading = true);
    try {
      final data = await _api.getTickets();
      setState(() => _tickets = data);
    } catch (e) {
      if (mounted) setState(() => _tickets = []);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
   Future<void> _deleteTicket(String id) async {
      try {
        await _api.deleteTicket(id);
        _refreshTickets();
      } catch (e) {
        if (mounted) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: TabBar(
            controller: _tabController,
            labelColor: Theme.of(context).colorScheme.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Theme.of(context).colorScheme.primary,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            tabs: const [
              Tab(text: "Scanned"),
              Tab(text: "Generated"),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildList(isGenerated: false),
              _buildList(isGenerated: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildList({required bool isGenerated}) {
    // Filter logic based on tab
    final displayList = _tickets.where((t) {
       final status = t.status.toLowerCase();
       final isRedeemed = status == 'redeemed' || t.redeemedAt != null;
       
       if (isGenerated) {
         // Show generated tickets (not redeemed)
         return !isRedeemed; 
       } else {
         // Show scanned/redeemed tickets
         return isRedeemed;
       }
    }).toList(); 

    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (displayList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isGenerated ? Icons.qr_code_2 : Icons.qr_code_scanner,
              size: 80,
              color: Colors.grey.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              isGenerated ? "No codes generated yet" : "No codes scanned yet",
              style: TextStyle(color: Colors.grey.withValues(alpha: 0.8), fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: displayList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final ticket = displayList[index];
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: isGenerated ? Colors.orangeAccent.withValues(alpha: 0.1) : Colors.greenAccent.withValues(alpha: 0.1),
              child: Icon(
                isGenerated ? Icons.edit : Icons.check_circle_outline,
                color: isGenerated ? Colors.orange : Colors.green,
              ),
            ),
            title: Text(ticket.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(ticket.id), // timestamp or content
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: () => _deleteTicket(ticket.id),
            ),
          ),
        );
      },
    );
  }
}
