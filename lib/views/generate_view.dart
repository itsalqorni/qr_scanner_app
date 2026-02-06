import 'package:flutter/material.dart';
import 'qr_result_page.dart';

class GenerateView extends StatelessWidget {
  const GenerateView({super.key});

  final List<Map<String, dynamic>> _actions = const [
    {'icon': Icons.link, 'label': 'URL', 'color': Colors.blue},
    {'icon': Icons.email_outlined, 'label': 'Email', 'color': Colors.redAccent},
    {'icon': Icons.contact_phone_outlined, 'label': 'Contact', 'color': Colors.orange},
    {'icon': Icons.wifi, 'label': 'Wi-Fi', 'color': Colors.purple},
    {'icon': Icons.text_fields, 'label': 'Text', 'color': Colors.green},
    {'icon': Icons.location_on_outlined, 'label': 'Location', 'color': Colors.teal},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2, // Slightly taller for premium look
      ),
      itemCount: _actions.length,
      itemBuilder: (context, index) {
        final item = _actions[index];
        return _buildCard(context, item);
      },
    );
  }

  Widget _buildCard(BuildContext context, Map<String, dynamic> item) {
    return InkWell(
      onTap: () => _showInputDialog(context, item['label'], item['icon']),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.light 
                ? const Color(0xFFEEEEEE) 
                : const Color(0xFF333333),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: (item['color'] as Color).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 30),
            ),
            const SizedBox(height: 16),
            Text(
              item['label'] as String,
              style: TextStyle(
                fontWeight: FontWeight.w600, 
                fontSize: 15,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showInputDialog(BuildContext context, String type, IconData icon) {
    final TextEditingController textController = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Icon(icon, size: 28),
                const SizedBox(width: 12),
                Text("Generate $type QR", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 30),
            TextField(
              controller: textController,
              decoration: InputDecoration(
                hintText: "Enter $type",
                filled: true,
                fillColor: Theme.of(context).brightness == Brightness.light ? Colors.grey[100] : Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                   if (textController.text.isNotEmpty) {
                     Navigator.pop(ctx); // Close Sheet
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (_) => GenerateResultPage(data: textController.text, title: type)),
                     );
                   }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text("Generate", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
