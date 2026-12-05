import 'package:flutter/material.dart';
import '../data/dummy_tickets.dart';
import '../models/ticket.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.tickets,
    required this.onOpenTicket,
    required this.onNavigateTab,
  });

  final List<IspTicket> tickets;
  final ValueChanged<IspTicket> onOpenTicket;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final total = tickets.length;
    final openCount =
        tickets.where((t) => t.status == TicketStatus.open).length;
    final progressCount =
        tickets.where((t) => t.status == TicketStatus.inProgress).length;
    final resolvedCount =
        tickets.where((t) => t.status == TicketStatus.resolved).length;
    final urgentTickets = tickets
        .where((t) => t.status != TicketStatus.resolved)
        .take(3)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Helpdesk'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: const Icon(
                Icons.circle,
                size: 10,
                color: Color(0xFF2E7D32),
              ),
              label: const Text('NOC Online', style: TextStyle(fontSize: 12)),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeaderBanner(
            openCount: openCount,
            onViewTickets: () => onNavigateTab(1),
            onViewMap: () => onNavigateTab(2),
          ),
          const SizedBox(height: 18),
          Text(
            'Ringkasan Tiket Gangguan',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              _StatCard(
                label: 'Total Tiket',
                count: total,
                icon: Icons.confirmation_number_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              _StatCard(
                label: 'Open (Baru)',
                count: openCount,
                icon: Icons.error_outline,
                color: TicketStatus.open.color,
              ),
              _StatCard(
                label: 'Diproses Teknisi',
                count: progressCount,
                icon: Icons.engineering_outlined,
                color: TicketStatus.inProgress.color,
              ),
              _StatCard(
                label: 'Selesai',
                count: resolvedCount,
                icon: Icons.check_circle_outline,
                color: TicketStatus.resolved.color,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tiket Aktif Terbaru',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => onNavigateTab(1),
                child: const Text('Lihat Semua'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (urgentTickets.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text('Semua tiket gangguan sudah terselesaikan.'),
                ),
              ),
            )
          else
            ...urgentTickets.map(
              (ticket) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: ticket.status.bgColor,
                    child: Icon(ticket.status.icon, color: ticket.status.color),
                  ),
                  title: Text(
                    ticket.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${ticket.id} • ${ticket.customerName} (${ticket.odpCode})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onOpenTicket(ticket),
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'Status Node ODP Jaringan',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: dummyNodes.map((node) {
                return ListTile(
                  leading: const Icon(Icons.hub_outlined, color: Colors.blue),
                  title: Text(
                    node.code,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(node.area),
                  trailing: Text(
                    '${node.activePorts}/${node.totalPorts} Port',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBanner extends StatelessWidget {
  const _HeaderBanner({
    required this.openCount,
    required this.onViewTickets,
    required this.onViewMap,
  });

  final int openCount;
  final VoidCallback onViewTickets;
  final VoidCallback onViewMap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, const Color(0xFF0D47A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'NetDesk ISP Support',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Terdapat $openCount tiket berstatus Open yang membutuhkan penanganan segera.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              FilledButton.tonalIcon(
                onPressed: onViewTickets,
                icon: const Icon(Icons.list_alt, size: 18),
                label: const Text('Daftar Tiket'),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: onViewMap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white54),
                ),
                icon: const Icon(Icons.map_outlined, size: 18),
                label: const Text('Peta Gangguan'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
  });

  final String label;
  final int count;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 24),
                Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
