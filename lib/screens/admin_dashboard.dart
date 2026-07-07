import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ══════════════════════════════════════════════════════════
//  AdminDashboard — Panel del Administrador
// ══════════════════════════════════════════════════════════

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_outlined,              label: 'Panel General'),
    _NavItem(icon: Icons.people_outlined,                 label: 'Usuarios'),
    _NavItem(icon: Icons.school_outlined,                 label: 'Estudiantes'),
    _NavItem(icon: Icons.cast_for_education_outlined,     label: 'Docentes'),
    _NavItem(icon: Icons.menu_book_outlined,              label: 'Materias y Grupos'),
    _NavItem(icon: Icons.calendar_month_outlined,         label: 'Horarios'),
    _NavItem(icon: Icons.bar_chart_outlined,              label: 'Reportes'),
    _NavItem(icon: Icons.grade_outlined,                  label: 'Boletines'),
    _NavItem(icon: Icons.notifications_outlined,          label: 'Comunicados'),
    _NavItem(icon: Icons.event_outlined,                  label: 'Calendario'),
    _NavItem(icon: Icons.settings_outlined,               label: 'Configuración'),
    _NavItem(icon: Icons.backup_outlined,                 label: 'Copias de Seguridad'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.adminPurple,
        title: const Text('Panel Administrador'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Text('R', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.adminPurple,
        icon: const Icon(Icons.person_add_outlined),
        label: Text('Nuevo usuario', style: GoogleFonts.dmSans(fontWeight: FontWeight.w600)),
        onPressed: () => _showNewUserDialog(context),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: AppColors.adminPurple,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white24,
                  backgroundImage: const NetworkImage(
                    'https://randomuser.me/api/portraits/men/32.jpg',
                  ),
                  onBackgroundImageError: (_, __) {},
                  child: const Icon(Icons.admin_panel_settings, color: Colors.white24, size: 28),
                ),
                const SizedBox(height: 10),
                Text('Rector/a Pérez', style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                Text('Administrador · SENA', style: GoogleFonts.dmSans(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              children: _navItems.asMap().entries.map((entry) {
                return DrawerMenuItem(
                  icon: entry.value.icon,
                  label: entry.value.label,
                  selected: _selectedIndex == entry.key,
                  activeColor: AppColors.adminPurple,
                  onTap: () {
                    setState(() => _selectedIndex = entry.key);
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ),
          ),
          const Divider(),
          DrawerMenuItem(
            icon: Icons.logout,
            label: 'Cerrar sesión',
            activeColor: Colors.red,
            onTap: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WelcomeBanner(
            greeting: '¡Buenos días!',
            name: 'Rector/a Pérez 🏫',
            subtitle: 'Hay 5 solicitudes de matrícula pendientes.',
            color: AppColors.adminPurple,
            bgColor: AppColors.adminPurpleBg,
          ),
          const SizedBox(height: 20),

          // KPIs institucionales
          _sectionHeader('Indicadores institucionales'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: const [
              StatCard(value: '1,248', label: 'Estudiantes activos',  icon: Icons.school_outlined,              color: AppColors.adminPurple),
              StatCard(value: '68',    label: 'Docentes',             icon: Icons.cast_for_education_outlined,  color: AppColors.teacherGreen),
              StatCard(value: '42',    label: 'Grupos activos',       icon: Icons.groups_outlined,              color: AppColors.studentBlue),
              StatCard(value: '94%',   label: 'Asistencia global',    icon: Icons.trending_up_outlined,         color: Colors.green),
              StatCard(value: '5',     label: 'Solicitudes pendientes', icon: Icons.pending_actions_outlined,   color: Colors.orange),
              StatCard(value: '3',     label: 'Comunicados activos',  icon: Icons.campaign_outlined,            color: Colors.red),
            ],
          ),
          const SizedBox(height: 24),

          // Acciones rápidas de administración
          _sectionHeader('Gestión rápida'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.0,
            children: [
              _AdminAction(icon: Icons.person_add_outlined,    label: 'Nuevo\nusuario',   color: AppColors.adminPurple, onTap: () => _showNewUserDialog(context)),
              _AdminAction(icon: Icons.group_add_outlined,     label: 'Nuevo\ngrupo',     color: AppColors.teacherGreen, onTap: () {}),
              _AdminAction(icon: Icons.campaign_outlined,      label: 'Comunicado',       color: Colors.orange, onTap: () => _showComunicadoDialog(context)),
              _AdminAction(icon: Icons.calendar_today_outlined,label: 'Horario',          color: AppColors.studentBlue, onTap: () {}),
              _AdminAction(icon: Icons.bar_chart_outlined,     label: 'Reportes',         color: Colors.teal, onTap: () {}),
              _AdminAction(icon: Icons.backup_outlined,        label: 'Respaldo',         color: Colors.grey, onTap: () {}),
            ],
          ),
          const SizedBox(height: 24),

          // Últimas actividades
          _sectionHeader('Actividad reciente'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  EventTile(
                    title: 'Nueva matrícula: Juan Pérez',
                    subtitle: 'Hace 10 minutos · Grado 9° A',
                    icon: Icons.person_add_outlined,
                    color: AppColors.adminPurple,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Docente agregado: Prof. Herrera',
                    subtitle: 'Hace 1 hora · Área: Ciencias',
                    icon: Icons.cast_for_education_outlined,
                    color: AppColors.teacherGreen,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Comunicado enviado',
                    subtitle: 'Hace 2 horas · 1,248 destinatarios',
                    icon: Icons.campaign_outlined,
                    color: Colors.orange,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Copia de seguridad completada',
                    subtitle: 'Hoy · 3:00 AM · Automática',
                    icon: Icons.backup_outlined,
                    color: Colors.green,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Tabla de grupos
          _sectionHeader('Grupos activos'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(1),
                  3: FlexColumnWidth(1.5),
                },
                children: [
                  _tableHeader(),
                  ..._tableRows([
                    ['Grado 11° A', 'Prof. González', '32', '94%'],
                    ['Grado 11° B', 'Prof. Torres',   '30', '91%'],
                    ['Grado 10° A', 'Prof. Ramírez',  '28', '96%'],
                    ['Grado 9° A',  'Prof. López',    '31', '88%'],
                    ['Grado 8° A',  'Prof. Díaz',     '29', '93%'],
                  ]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 80), // espacio para FAB
        ],
      ),
    );
  }

  TableRow _tableHeader() {
    return TableRow(
      decoration: BoxDecoration(
        color: AppColors.adminPurple.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      children: ['Grupo', 'Docente', 'Est.', 'Asist.'].map((h) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Text(h, style: GoogleFonts.dmSans(fontWeight: FontWeight.w800, fontSize: 12, color: AppColors.adminPurple)),
        );
      }).toList(),
    );
  }

  List<TableRow> _tableRows(List<List<String>> data) {
    return data.asMap().entries.map((entry) {
      final isEven = entry.key % 2 == 0;
      return TableRow(
        decoration: BoxDecoration(color: isEven ? Colors.white : AppColors.background),
        children: entry.value.map((cell) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
            child: Text(cell, style: GoogleFonts.dmSans(fontSize: 13)),
          );
        }).toList(),
      );
    }).toList();
  }

  void _showNewUserDialog(BuildContext context) {
    final nameCtrl  = TextEditingController();
    final emailCtrl = TextEditingController();
    String role = 'Estudiante';
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text('Nuevo usuario', style: GoogleFonts.dmSans(fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl,  decoration: const InputDecoration(labelText: 'Nombre completo', prefixIcon: Icon(Icons.person_outline))),
              const SizedBox(height: 12),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Correo', prefixIcon: Icon(Icons.email_outlined))),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: role,
                decoration: const InputDecoration(labelText: 'Rol', prefixIcon: Icon(Icons.badge_outlined)),
                items: ['Estudiante', 'Docente', 'Administrador']
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (v) => setD(() => role = v!),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.adminPurple),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('✅ Usuario creado exitosamente'), backgroundColor: AppColors.adminPurple),
                );
              },
              child: const Text('Crear'),
            ),
          ],
        ),
      ),
    );
  }

  void _showComunicadoDialog(BuildContext context) {
    final titleCtrl   = TextEditingController();
    final messageCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Enviar comunicado', style: GoogleFonts.dmSans(fontWeight: FontWeight.w800)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Asunto', prefixIcon: Icon(Icons.title))),
            const SizedBox(height: 12),
            TextField(
              controller: messageCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Mensaje', prefixIcon: Icon(Icons.message_outlined)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('📢 Comunicado enviado a todos los usuarios'), backgroundColor: Colors.orange),
              );
            },
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
        title,
        style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark),
      );
}

class _AdminAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _AdminAction({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
