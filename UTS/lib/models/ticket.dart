import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum TicketStatus {
  open('Open', Color(0xFFD32F2F), Color(0xFFFFEBEE), Icons.error_outline),
  inProgress(
    'Diproses',
    Color(0xFFEF6C00),
    Color(0xFFFFF3E0),
    Icons.engineering_outlined,
  ),
  resolved(
    'Selesai',
    Color(0xFF2E7D32),
    Color(0xFFE8F5E9),
    Icons.check_circle_outline,
  );

  const TicketStatus(this.label, this.color, this.bgColor, this.icon);

  final String label;
  final Color color;
  final Color bgColor;
  final IconData icon;
}

enum TicketPriority {
  high('Tinggi', Color(0xFFC62828)),
  medium('Sedang', Color(0xFFEF6C00)),
  low('Rendah', Color(0xFF1565C0));

  const TicketPriority(this.label, this.color);

  final String label;
  final Color color;
}

class IspTicket {
  IspTicket({
    required this.id,
    required this.title,
    required this.description,
    required this.customerName,
    required this.customerId,
    required this.phone,
    required this.address,
    required this.packageName,
    required this.odpCode,
    required this.ontSerial,
    required this.technician,
    required this.createdAt,
    required this.location,
    required this.status,
    required this.priority,
    required this.timeline,
  });

  final String id;
  final String title;
  final String description;
  final String customerName;
  final String customerId;
  final String phone;
  final String address;
  final String packageName;
  final String odpCode;
  final String ontSerial;
  final String technician;
  final String createdAt;
  final LatLng location;
  TicketStatus status;
  final TicketPriority priority;
  final List<String> timeline;
}

class IspNode {
  const IspNode({
    required this.code,
    required this.area,
    required this.location,
    required this.activePorts,
    required this.totalPorts,
  });

  final String code;
  final String area;
  final LatLng location;
  final int activePorts;
  final int totalPorts;
}
