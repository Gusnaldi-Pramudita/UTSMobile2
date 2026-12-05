import 'package:flutter/material.dart';
import '../data/dummy_tickets.dart';
import '../models/ticket.dart';
import 'about_screen.dart';
import 'dashboard_screen.dart';
import 'map_screen.dart';
import 'ticket_detail_screen.dart';
import 'ticket_list_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late final List<IspTicket> _tickets;
  IspTicket? _focusedMapTicket;

  @override
  void initState() {
    super.initState();
    _tickets = createInitialTickets();
  }

  void _openTicketDetail(IspTicket ticket) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TicketDetailScreen(
          ticket: ticket,
          onStatusChanged: (_) => setState(() {}),
          onViewOnMap: () {
            setState(() {
              _focusedMapTicket = ticket;
              _currentIndex = 2;
            });
          },
        ),
      ),
    );
  }

  void _addTicket(IspTicket ticket) {
    setState(() {
      _tickets.insert(0, ticket);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        tickets: _tickets,
        onOpenTicket: _openTicketDetail,
        onNavigateTab: (index) => setState(() => _currentIndex = index),
      ),
      TicketListScreen(
        tickets: _tickets,
        onOpenTicket: _openTicketDetail,
        onAddTicket: _addTicket,
      ),
      MapScreen(
        tickets: _tickets,
        focusedTicket: _focusedMapTicket,
        onOpenTicket: _openTicketDetail,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.confirmation_number_outlined),
            selectedIcon: Icon(Icons.confirmation_number),
            label: 'Tiket',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Peta',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
