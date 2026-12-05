import 'package:flutter/material.dart';
import '../models/ticket.dart';

class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({
    super.key,
    required this.ticket,
    required this.onStatusChanged,
    this.onViewOnMap,
  });

  final IspTicket ticket;
  final ValueChanged<TicketStatus> onStatusChanged;
  final VoidCallback? onViewOnMap;

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late TicketStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.ticket.status;
  }

  void _updateStatus(TicketStatus newStatus) {
    setState(() {
      _currentStatus = newStatus;
      widget.ticket.status = newStatus;
      widget.ticket.timeline.add(
        'Status diperbarui menjadi "${newStatus.label}" oleh Helpdesk',
      );
    });
    widget.onStatusChanged(newStatus);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status tiket ${widget.ticket.id} diubah ke ${newStatus.label}',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ticket = widget.ticket;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(ticket.id),
        actions: [
          if (widget.onViewOnMap != null)
            IconButton(
              tooltip: 'Lihat di Peta',
              icon: const Icon(Icons.map_outlined),
              onPressed: () {
                Navigator.of(context).pop();
                widget.onViewOnMap!();
              },
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _currentStatus.bgColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _currentStatus.icon,
                              size: 16,
                              color: _currentStatus.color,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _currentStatus.label,
                              style: TextStyle(
                                color: _currentStatus.color,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: ticket.priority.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Prioritas ${ticket.priority.label}',
                          style: TextStyle(
                            color: ticket.priority.color,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ticket.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 15,
                        color: colorScheme.outline,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Dibuat: ${ticket.createdAt}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Text(
                    'Deskripsi Keluhan',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ticket.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Informasi Pelanggan',
            icon: Icons.person_outline,
            children: [
              _InfoRow(label: 'Nama Pelanggan', value: ticket.customerName),
              _InfoRow(label: 'ID Pelanggan', value: ticket.customerId),
              _InfoRow(label: 'No. Telepon', value: ticket.phone),
              _InfoRow(label: 'Paket Layanan', value: ticket.packageName),
              _InfoRow(label: 'Alamat', value: ticket.address),
            ],
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Data Teknis & Jaringan ISP',
            icon: Icons.settings_input_antenna,
            children: [
              _InfoRow(label: 'Kode ODP / Node', value: ticket.odpCode),
              _InfoRow(label: 'Serial ONT / Modem', value: ticket.ontSerial),
              _InfoRow(label: 'Teknisi Bertugas', value: ticket.technician),
              _InfoRow(
                label: 'Koordinat',
                value:
                    '${ticket.location.latitude.toStringAsFixed(4)}, ${ticket.location.longitude.toStringAsFixed(4)}',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Riwayat Penanganan',
            icon: Icons.timeline,
            children: [
              for (int i = 0; i < ticket.timeline.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        i == ticket.timeline.length - 1
                            ? Icons.radio_button_checked
                            : Icons.check_circle,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          ticket.timeline[i],
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Perbarui Status Tiket',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: TicketStatus.values.map((status) {
              final isSelected = _currentStatus == status;
              return ChoiceChip(
                label: Text(status.label),
                selected: isSelected,
                avatar: Icon(status.icon, size: 18, color: status.color),
                onSelected: isSelected ? null : (_) => _updateStatus(status),
              );
            }).toList(),
          ),
          if (widget.onViewOnMap != null) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onViewOnMap!();
              },
              icon: const Icon(Icons.location_on_outlined),
              label: const Text('Lihat Lokasi Gangguan di Peta'),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
