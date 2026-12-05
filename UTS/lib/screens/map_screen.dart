import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../data/dummy_tickets.dart';
import '../models/ticket.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    required this.tickets,
    required this.onOpenTicket,
    this.focusedTicket,
  });

  final List<IspTicket> tickets;
  final ValueChanged<IspTicket> onOpenTicket;
  final IspTicket? focusedTicket;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  TicketStatus? _statusFilter;
  IspTicket? _selectedTicket;

  static const LatLng _bandungCenter = LatLng(-6.9175, 107.6191);

  @override
  void initState() {
    super.initState();
    _selectedTicket = widget.focusedTicket;
  }

  @override
  void didUpdateWidget(covariant MapScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusedTicket != null &&
        widget.focusedTicket != oldWidget.focusedTicket) {
      setState(() => _selectedTicket = widget.focusedTicket);
      _mapController.move(widget.focusedTicket!.location, 15.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredTickets = widget.tickets
        .where((t) => _statusFilter == null || t.status == _statusFilter)
        .toList();

    final initialCenter = widget.focusedTicket?.location ?? _bandungCenter;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Sebaran Gangguan ISP'),
        actions: [
          IconButton(
            tooltip: 'Pusatkan Peta',
            icon: const Icon(Icons.my_location),
            onPressed: () {
              _mapController.move(_bandungCenter, 12.8);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: widget.focusedTicket != null ? 15.0 : 12.8,
              onTap: (_, _) => setState(() => _selectedTicket = null),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.gusnaldi.uts.uts_isp_helpdesk',
              ),
              MarkerLayer(
                markers: [
                  ...dummyNodes.map(
                    (node) => Marker(
                      point: node.location,
                      width: 40,
                      height: 40,
                      child: Tooltip(
                        message: '${node.code} (${node.area})',
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.blue.shade700,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.hub,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                  ...filteredTickets.map(
                    (ticket) => Marker(
                      point: ticket.location,
                      width: 44,
                      height: 44,
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _selectedTicket = ticket);
                          _mapController.move(ticket.location, 14.5);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: ticket.status.color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _selectedTicket?.id == ticket.id
                                  ? Colors.yellowAccent
                                  : Colors.white,
                              width: _selectedTicket?.id == ticket.id ? 3 : 2,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            ticket.status.icon,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            top: 10,
            left: 12,
            right: 12,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _MapFilterChip(
                    label: 'Semua',
                    selected: _statusFilter == null,
                    onTap: () => setState(() => _statusFilter = null),
                  ),
                  ...TicketStatus.values.map(
                    (status) => _MapFilterChip(
                      label: status.label,
                      selected: _statusFilter == status,
                      color: status.color,
                      onTap: () => setState(() => _statusFilter = status),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_selectedTicket != null)
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${_selectedTicket!.id} • ${_selectedTicket!.odpCode}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            visualDensity: VisualDensity.compact,
                            onPressed: () =>
                                setState(() => _selectedTicket = null),
                          ),
                        ],
                      ),
                      Text(
                        _selectedTicket!.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_selectedTicket!.customerName} — ${_selectedTicket!.address}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(
                            label: Text(_selectedTicket!.status.label),
                            backgroundColor: _selectedTicket!.status.bgColor,
                            labelStyle: TextStyle(
                              color: _selectedTicket!.status.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          FilledButton.icon(
                            onPressed: () =>
                                widget.onOpenTicket(_selectedTicket!),
                            icon: const Icon(Icons.open_in_new, size: 16),
                            label: const Text('Lihat Detail'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MapFilterChip extends StatelessWidget {
  const _MapFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(20),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          avatar: color != null
              ? Icon(Icons.circle, size: 12, color: color)
              : null,
          onSelected: (_) => onTap(),
        ),
      ),
    );
  }
}
