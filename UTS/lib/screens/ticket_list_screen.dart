import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/ticket.dart';

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({
    super.key,
    required this.tickets,
    required this.onOpenTicket,
    required this.onAddTicket,
  });

  final List<IspTicket> tickets;
  final ValueChanged<IspTicket> onOpenTicket;
  final ValueChanged<IspTicket> onAddTicket;

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  String _searchQuery = '';
  TicketStatus? _selectedStatus;

  List<IspTicket> get _filteredTickets {
    return widget.tickets.where((ticket) {
      final matchesStatus =
          _selectedStatus == null || ticket.status == _selectedStatus;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          ticket.id.toLowerCase().contains(q) ||
          ticket.title.toLowerCase().contains(q) ||
          ticket.customerName.toLowerCase().contains(q) ||
          ticket.odpCode.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  void _showCreateTicketDialog() {
    final titleController = TextEditingController();
    final customerController = TextEditingController();
    final addressController = TextEditingController();
    final descController = TextEditingController();
    TicketPriority selectedPriority = TicketPriority.medium;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Buat Tiket Helpdesk Baru'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Judul Gangguan',
                        hintText: 'Contoh: Modem LOS Merah',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: customerController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Pelanggan',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: addressController,
                      decoration: const InputDecoration(
                        labelText: 'Alamat',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: descController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi Keluhan',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<TicketPriority>(
                      initialValue: selectedPriority,
                      decoration: const InputDecoration(labelText: 'Prioritas'),
                      items: TicketPriority.values
                          .map(
                            (p) => DropdownMenuItem(
                              value: p,
                              child: Text(p.label),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() => selectedPriority = val);
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    final customer = customerController.text.trim();
                    if (title.isEmpty || customer.isEmpty) return;

                    final nextNum = widget.tickets.length + 1;
                    final newTicket = IspTicket(
                      id: 'TKT-2026-00$nextNum',
                      title: title,
                      description: descController.text.trim().isEmpty
                          ? 'Laporan gangguan baru dari pelanggan $customer.'
                          : descController.text.trim(),
                      customerName: customer,
                      customerId: 'CUST-${89000 + nextNum}',
                      phone: '0812-0000-000$nextNum',
                      address: addressController.text.trim().isEmpty
                          ? 'Bandung, Jawa Barat'
                          : addressController.text.trim(),
                      packageName: 'Fiber Home 50 Mbps',
                      odpCode: 'ODP-BDG-01',
                      ontSerial: 'ZTEG-NEW-00$nextNum',
                      technician: 'Menunggu Penugasan',
                      createdAt: 'Baru saja',
                      location: const LatLng(-6.9050, 107.6150),
                      status: TicketStatus.open,
                      priority: selectedPriority,
                      timeline: ['Tiket baru dibuat melalui Aplikasi NetDesk ISP'],
                    );

                    widget.onAddTicket(newTicket);
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredTickets;

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tiket Gangguan')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateTicketDialog,
        icon: const Icon(Icons.add),
        label: const Text('Buat Tiket'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari ID tiket, pelanggan, atau ODP...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('Semua'),
                    selected: _selectedStatus == null,
                    onSelected: (_) => setState(() => _selectedStatus = null),
                  ),
                ),
                ...TicketStatus.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(status.label),
                      selected: _selectedStatus == status,
                      onSelected: (_) =>
                          setState(() => _selectedStatus = status),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text('Tidak ada tiket yang sesuai filter.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final ticket = items[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => widget.onOpenTicket(ticket),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      ticket.id,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ticket.status.bgColor,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        ticket.status.label,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.bold,
                                          color: ticket.status.color,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  ticket.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  ticket.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const Divider(height: 18),
                                Row(
                                  children: [
                                    const Icon(Icons.person_outline, size: 15),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        ticket.customerName,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 12.5),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.router_outlined,
                                      size: 15,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      ticket.odpCode,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
