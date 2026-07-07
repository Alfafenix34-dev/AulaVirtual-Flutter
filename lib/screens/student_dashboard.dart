import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ══════════════════════════════════════════════════════════
//  StudentDashboard — Panel del Estudiante
// ══════════════════════════════════════════════════════════

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_outlined,       label: 'Mi Panel'),
    _NavItem(icon: Icons.grade_outlined,           label: 'Mis Notas'),
    _NavItem(icon: Icons.event_available_outlined, label: 'Asistencia'),
    _NavItem(icon: Icons.calendar_month_outlined,  label: 'Horario'),
    _NavItem(icon: Icons.folder_open_outlined,     label: 'Material'),
    _NavItem(icon: Icons.forum_outlined,           label: 'Foros'),
    _NavItem(icon: Icons.notifications_outlined,   label: 'Comunicados'),
    _NavItem(icon: Icons.person_outline,           label: 'Mi Perfil'),
    _NavItem(icon: Icons.settings_outlined,        label: 'Configuración'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.studentBlue,
        title: const Text('Mi Panel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Text('M', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          // Encabezado del drawer
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: AppColors.studentBlue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white24,
                  backgroundImage: const NetworkImage(
                    'https://randomuser.me/api/portraits/women/68.jpg',
                  ),
                  onBackgroundImageError: (_, __) {},
                  child: const Icon(Icons.person, color: Colors.white24, size: 30),
                ),
                const SizedBox(height: 10),
                Text(
                  'María García',
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Estudiante · Grado 11°',
                  style: GoogleFonts.dmSans(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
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
                  activeColor: AppColors.studentBlue,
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
          // Banner de bienvenida
          WelcomeBanner(
            greeting: '¡Buenos días!',
            name: 'María García 👋',
            subtitle: 'Tienes 3 tareas pendientes esta semana.',
            color: AppColors.studentBlue,
            bgColor: AppColors.studentBlueBg,
          ),
          const SizedBox(height: 20),

          // Estadísticas
          _sectionHeader('Resumen académico'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: const [
              StatCard(value: '4.2', label: 'Promedio general', icon: Icons.star_outline, color: AppColors.studentBlue),
              StatCard(value: '95%', label: 'Asistencia', icon: Icons.check_circle_outline, color: Colors.green),
              StatCard(value: '3',   label: 'Tareas pendientes', icon: Icons.assignment_outlined, color: Colors.orange),
              StatCard(value: '8',   label: 'Materias activas', icon: Icons.menu_book_outlined, color: AppColors.senaGreen),
            ],
          ),
          const SizedBox(height: 24),

          // Próximas actividades
          _sectionHeader('Próximas actividades'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  EventTile(
                    title: 'Entrega: Ensayo de Español',
                    subtitle: 'Hoy · 11:59 PM',
                    icon: Icons.assignment_outlined,
                    color: Colors.red,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Parcial de Matemáticas',
                    subtitle: 'Mañana · 8:00 AM · Aula 201',
                    icon: Icons.quiz_outlined,
                    color: Colors.orange,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Clase de Ciencias Naturales',
                    subtitle: 'Miércoles · 10:00 AM',
                    icon: Icons.science_outlined,
                    color: AppColors.senaGreen,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Reunión de padres',
                    subtitle: 'Viernes · 3:00 PM · Auditorio',
                    icon: Icons.people_outlined,
                    color: AppColors.studentBlue,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Horario del día
          _sectionHeader('Horario de hoy'),
          const SizedBox(height: 12),
          ..._buildSchedule([
            ['7:00', 'Matemáticas', 'Prof. Ramírez', Icons.calculate_outlined, AppColors.studentBlue],
            ['9:00', 'Español', 'Prof. Torres', Icons.menu_book_outlined, Colors.purple],
            ['11:00', 'Ciencias', 'Prof. López', Icons.science_outlined, AppColors.senaGreen],
            ['2:00', 'Historia', 'Prof. Díaz', Icons.history_edu_outlined, Colors.brown],
          ]),
          const SizedBox(height: 24),

          // Mis calificaciones recientes
          _sectionHeader('Calificaciones recientes'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  _gradeRow('Matemáticas', '4.5', Colors.green),
                  _gradeRow('Español', '3.8', Colors.orange),
                  _gradeRow('Ciencias Naturales', '4.0', Colors.green),
                  _gradeRow('Historia', '4.2', Colors.green),
                  _gradeRow('Inglés', '3.5', Colors.orange),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSchedule(List<List<dynamic>> items) {
    return items.map((item) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            SizedBox(
              width: 48,
              child: Text(
                item[0] as String,
                style: GoogleFonts.dmSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textGrey,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (item[4] as Color).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border(
                    left: BorderSide(color: item[4] as Color, width: 3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(item[3] as IconData, color: item[4] as Color, size: 18),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item[1] as String,
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppColors.textDark,
                          ),
                        ),
                        Text(
                          item[2] as String,
                          style: GoogleFonts.dmSans(
                            fontSize: 12,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _gradeRow(String subject, String grade, Color color) {
    return ListTile(
      dense: true,
      title: Text(
        subject,
        style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          grade,
          style: GoogleFonts.dmSans(
            color: color,
            fontWeight: FontWeight.w800,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppColors.textDark,
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
