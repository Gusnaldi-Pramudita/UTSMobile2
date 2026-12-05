import 'package:latlong2/latlong.dart';
import '../models/ticket.dart';

final List<IspNode> dummyNodes = [
  const IspNode(
    code: 'ODP-BDG-01',
    area: 'Dago / Coblong',
    location: LatLng(-6.8915, 107.6107),
    activePorts: 14,
    totalPorts: 16,
  ),
  const IspNode(
    code: 'ODP-BDG-02',
    area: 'Buah Batu',
    location: LatLng(-6.9456, 107.6378),
    activePorts: 12,
    totalPorts: 16,
  ),
  const IspNode(
    code: 'ODP-BDG-03',
    area: 'Pasteur / Sukajadi',
    location: LatLng(-6.8938, 107.5882),
    activePorts: 16,
    totalPorts: 16,
  ),
];

List<IspTicket> createInitialTickets() {
  return [
    IspTicket(
      id: 'TKT-2026-001',
      title: 'LOS Merah pada Modem ONT',
      description:
          'Pelanggan melaporkan koneksi internet mati total sejak pukul 07.30 WIB. Indikator LOS pada modem ONT berkedip merah, kemungkinan kabel dropcore putus atau redaman tinggi di ODP-BDG-01.',
      customerName: 'Budi Santoso',
      customerId: 'CUST-88412',
      phone: '0812-2345-6789',
      address: 'Jl. Ir. H. Juanda No. 142, Coblong, Bandung',
      packageName: 'Fiber Home 50 Mbps',
      odpCode: 'ODP-BDG-01',
      ontSerial: 'ZTEG-F670L-9921',
      technician: 'Rizky Pratama',
      createdAt: '05 Des 2026, 07:45',
      location: const LatLng(-6.8902, 107.6132),
      status: TicketStatus.open,
      priority: TicketPriority.high,
      timeline: [
        '07:45 - Tiket dibuat oleh Pelanggan melalui WhatsApp CS',
        '07:50 - Validasi NOC: Optical Power -34 dBm (LOS)',
        '08:00 - Menunggu penugasan teknisi lapangan',
      ],
    ),
    IspTicket(
      id: 'TKT-2026-002',
      title: 'Koneksi Lambat & Packet Loss Tinggi',
      description:
          'Kecepatan download hanya 3 Mbps dari paket 100 Mbps, ping ke gateway lokal > 120 ms disertai RTO berkala saat jam kerja.',
      customerName: 'PT Sinar Digital Nusantara',
      customerId: 'CORP-10294',
      phone: '0811-9988-7766',
      address: 'Jl. Dr. Djunjunan No. 88, Pasteur, Bandung',
      packageName: 'Dedicated Biz 100 Mbps',
      odpCode: 'ODP-BDG-03',
      ontSerial: 'HWTC-HG8245H-4410',
      technician: 'Andi Wijaya',
      createdAt: '05 Des 2026, 09:10',
      location: const LatLng(-6.8949, 107.5905),
      status: TicketStatus.inProgress,
      priority: TicketPriority.high,
      timeline: [
        '09:10 - Tiket masuk dari portal pelanggan corporate',
        '09:20 - NOC melakukan pengecekan traffic & port OLT',
        '09:40 - Teknisi Andi Wijaya menuju lokasi untuk cek patchcord',
      ],
    ),
    IspTicket(
      id: 'TKT-2026-003',
      title: 'Permintaan Pindah Posisi Router WiFi',
      description:
          'Pelanggan meminta relokasi router dari ruang tamu ke lantai 2 karena sinyal WiFi di ruang kerja kurang optimal.',
      customerName: 'Siti Aminah',
      customerId: 'CUST-77301',
      phone: '0813-4455-6677',
      address: 'Jl. Buah Batu No. 215, Lengkong, Bandung',
      packageName: 'Fiber Home 30 Mbps',
      odpCode: 'ODP-BDG-02',
      ontSerial: 'FH-HG6145F-1120',
      technician: 'Dedi Kurniawan',
      createdAt: '05 Des 2026, 10:15',
      location: const LatLng(-6.9438, 107.6352),
      status: TicketStatus.inProgress,
      priority: TicketPriority.medium,
      timeline: [
        '10:15 - Tiket dibuat oleh Admin Helpdesk',
        '10:30 - Jadwal kunjungan teknisi disetujui pukul 13.00 WIB',
      ],
    ),
    IspTicket(
      id: 'TKT-2026-004',
      title: 'Ganti Password WiFi & Setting Bridge',
      description:
          'Pelanggan membutuhkan konfigurasi ulang SSID WiFi serta aktivasi mode bridge ke router MikroTik pribadi.',
      customerName: 'Fajar Ramadhan',
      customerId: 'CUST-65120',
      phone: '0857-1122-3344',
      address: 'Jl. Merdeka No. 54, Sumur Bandung',
      packageName: 'Gamer Pro 75 Mbps',
      odpCode: 'ODP-BDG-01',
      ontSerial: 'ZTEG-F609-7832',
      technician: 'NOC Remote Team',
      createdAt: '04 Des 2026, 16:20',
      location: const LatLng(-6.9125, 107.6101),
      status: TicketStatus.resolved,
      priority: TicketPriority.low,
      timeline: [
        '16:20 - Tiket diterima oleh Helpdesk',
        '16:35 - Konfigurasi remote via ACS TR-069 berhasil',
        '16:45 - Pelanggan mengonfirmasi koneksi normal, tiket ditutup',
      ],
    ),
    IspTicket(
      id: 'TKT-2026-005',
      title: 'Intermittent Putus-Nyambung Sore Hari',
      description:
          'Koneksi sering terputus setiap 15 menit sejak kemarin sore. Diduga konektor SC/APC di tiang ODP longgar terkena angin.',
      customerName: 'Klinik Sehat Mandiri',
      customerId: 'CORP-20451',
      phone: '0818-7766-5544',
      address: 'Jl. Soekarno Hatta No. 410, Buah Batu, Bandung',
      packageName: 'Business Lite 50 Mbps',
      odpCode: 'ODP-BDG-02',
      ontSerial: 'HWTC-EG8145V5-3309',
      technician: 'Rizky Pratama',
      createdAt: '05 Des 2026, 11:05',
      location: const LatLng(-6.9482, 107.6410),
      status: TicketStatus.open,
      priority: TicketPriority.medium,
      timeline: [
        '11:05 - Laporan masuk dari admin klinik',
        '11:12 - Terdeteksi flapping pada port GPON 0/1/4',
      ],
    ),
  ];
}
