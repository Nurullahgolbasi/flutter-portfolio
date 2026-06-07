import 'package:flutter/material.dart';
import '../app_state.dart';

class RemindersTab extends StatefulWidget {
  const RemindersTab({super.key});

  @override
  State<RemindersTab> createState() => _RemindersTabState();
}

class _RemindersTabState extends State<RemindersTab> {
  void _addReminder() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const _AddReminderDialog(),
    );
    if (result != null) setState(() => AppState.reminders.add(result));
  }

  void _deleteReminder(int index) => setState(() => AppState.reminders.removeAt(index));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('HATIRLATICI',
            style: TextStyle(
                color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 2)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReminder,
        backgroundColor: const Color(0xFF0D47A1),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: AppState.reminders.isEmpty
          ? const Center(
              child: Text('Henüz hatırlatıcı yok.\n+ ile ekleyin.',
                  textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: AppState.reminders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final r = AppState.reminders[i];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: const Color(0xFFDCF0F8), borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                            color: const Color(0xFF29B6F6).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.alarm, color: Color(0xFF0D47A1), size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r['time'] ?? '',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF0D47A1))),
                            const SizedBox(height: 2),
                            Text(r['message'] ?? '',
                                style: const TextStyle(color: Colors.black87, fontSize: 13)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                        onPressed: () => _deleteReminder(i),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _AddReminderDialog extends StatefulWidget {
  const _AddReminderDialog();

  @override
  State<_AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends State<_AddReminderDialog> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  final _msgCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Hatırlatıcı Ekle',
          style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.access_time, color: Color(0xFF29B6F6)),
            title: Text('Saat: ${_selectedTime.format(context)}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            onTap: () async {
              final picked = await showTimePicker(context: context, initialTime: _selectedTime);
              if (picked != null) setState(() => _selectedTime = picked);
            },
          ),
          TextField(
            controller: _msgCtrl,
            decoration: InputDecoration(
                hintText: 'Mesaj',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal')),
        ElevatedButton(
          onPressed: () {
            final h = _selectedTime.hour.toString().padLeft(2, '0');
            final m = _selectedTime.minute.toString().padLeft(2, '0');
            Navigator.pop(context, {
              'time': '$h:$m',
              'message': _msgCtrl.text.isEmpty ? 'Su içmeyi unutma!' : _msgCtrl.text,
            });
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0D47A1), foregroundColor: Colors.white),
          child: const Text('Ekle'),
        ),
      ],
    );
  }
}
