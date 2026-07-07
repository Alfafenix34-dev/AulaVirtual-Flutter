import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ══════════════════════════════════════════════════════════
//  TeacherDashboard — Panel del Docente
// ══════════════════════════════════════════════════════════

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_outlined,       label: 'Mi Panel'),
    _NavItem(icon: Icons.groups_outlined,          label: 'Mis Cursos'),
    _NavItem(icon: Icons.event_available_outlined, label: 'Asistencia'),
    _NavItem(icon: Icons.grade_outlined,           label: 'Calificaciones'),
    _NavItem(icon: Icons.upload_file_outlined,     label: 'Material de Clase'),
    _NavItem(icon: Icons.forum_outlined,           label: 'Foros'),
    _NavItem(icon: Icons.bar_chart_outlined,       label: 'Reportes del Grupo'),
    _NavItem(icon: Icons.person_outline,           label: 'Mi Perfil'),
    _NavItem(icon: Icons.settings_outlined,        label: 'Configuración'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.teacherGreen,
        title: const Text('Panel Docente'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Text('G', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: AppColors.teacherGreen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white24,
                  backgroundImage: const NetworkImage(
                    'https://randomuser.me/api/portraits/men/45.jpg',
                  ),
                  onBackgroundImageError: (_, __) {},
                  child: const Icon(Icons.cast_for_education, color: Colors.white24, size: 28),
                ),
                const SizedBox(height: 10),
                Text('Prof. González', style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                Text('Docente · Matemáticas', style: GoogleFonts.dmSans(color: Colors.white70, fontSize: 12)),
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
                  activeColor: AppColors.teacherGreen,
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
            name: 'Prof. González 📚',
            subtitle: 'Tienes clase de Matemáticas 11° a las 7:00 AM.',
            color: AppColors.teacherGreen,
            bgColor: AppColors.teacherGreenBg,
          ),
          const SizedBox(height: 20),

          // Acciones rápidas
          _sectionHeader('Acciones rápidas'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _QuickActionButton(
                  label: 'Tomar asistencia',
                  icon: Icons.fact_check_outlined,
                  color: AppColors.teacherGreen,
                  onTap: () => _showAttendanceSheet(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionButton(
                  label: 'Ingresar notas',
                  icon: Icons.grade_outlined,
                  color: AppColors.studentBlue,
                  onTap: () => _showGradesSheet(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Estadísticas
          _sectionHeader('Resumen del período'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: const [
              StatCard(value: '4',   label: 'Cursos activos', icon: Icons.groups_outlined, color: AppColors.teacherGreen),
              StatCard(value: '128', label: 'Estudiantes', icon: Icons.school_outlined, color: AppColors.studentBlue),
              StatCard(value: '3',   label: 'Por calificar', icon: Icons.assignment_late_outlined, color: Colors.orange),
              StatCard(value: '92%', label: 'Asistencia media', icon: Icons.trending_up_outlined, color: Colors.green),
            ],
          ),
          const SizedBox(height: 24),

          // Mis cursos
          _sectionHeader('Mis cursos'),
          const SizedBox(height: 12),
          ..._buildCourseCards(),
          const SizedBox(height: 24),

          // Próximas clases
          _sectionHeader('Horario de hoy'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  EventTile(
                    title: 'Matemáticas — Grado 11°',
                    subtitle: '7:00 AM · Aula 201 · 32 estudiantes',
                    icon: Icons.calculate_outlined,
                    color: AppColors.teacherGreen,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Álgebra — Grado 10°',
                    subtitle: '9:00 AM · Aula 105 · 28 estudiantes',
                    icon: Icons.calculate_outlined,
                    color: AppColors.studentBlue,
                  ),
                  Divider(),
                  EventTile(
                    title: 'Estadística — Grado 9°',
                    subtitle: '2:00 PM · Aula 203 · 30 estudiantes',
                    icon: Icons.bar_chart_outlined,
                    color: Colors.purple,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCourseCards() {
    final courses = [
      ['Matemáticas', 'Grado 11°', '32 est.', AppColors.teacherGreen, 0.78],
      ['Álgebra', 'Grado 10°', '28 est.', AppColors.studentBlue, 0.65],
      ['Estadística', 'Grado 9°', '30 est.', Colors.purple, 0.82],
      ['Cálculo Básico', 'Grado 10° B', '25 est.', Colors.teal, 0.70],
    ];
    return courses.map((c) {
      final progress = c[4] as double;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: (c[3] as Color).withOpacity(0.15),
                  child: Icon(Icons.menu_book_outlined, color: c[3] as Color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c[0] as String, style: GoogleFonts.dmSans(fontWeight: FontWeight.w700, fontSize: 14)),
                      Text('${c[1]} · ${c[2]}', style: GoogleFonts.dmSans(color: AppColors.textGrey, fontSize: 12)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: progress,
                                backgroundColor: AppColors.divider,
                                valueColor: AlwaysStoppedAnimation(c[3] as Color),
                                minHeight: 5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.textGrey, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textGrey),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  void _showAttendanceSheet(BuildContext context) {
    final students = ['Ana Martínez', 'Carlos López', 'Diana Torres', 'Eduardo Ríos', 'Fernanda Gómez'];
    final Map<String, bool> attendance = {for (var s in students) s: true};
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tomar asistencia', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800)),
              Text('Matemáticas 11° — Hoy', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.textGrey)),
              const SizedBox(height: 16),
              ...students.map((s) => SwitchListTile(
                title: Text(s, style: GoogleFonts.dmSans(fontSize: 14)),
                value: attendance[s]!,
                activeColor: AppColors.teacherGreen,
                onChanged: (v) => setSheet(() => attendance[s] = v),
              )),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.teacherGreen),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('✅ Asistencia guardada'), backgroundColor: AppColors.teacherGreen),
                    );
                  },
                  child: const Text('Guardar asistencia'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showGradesSheet(BuildContext context) {
    final students = ['Ana Martínez', 'Carlos López', 'Diana Torres', 'Eduardo Ríos'];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ingresar notas', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800)),
            Text('Parcial 2 · Matemáticas 11°', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.textGrey)),
            const SizedBox(height: 16),
            ...students.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Expanded(child: Text(s, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w500))),
                  SizedBox(
                    width: 90,
                    child: TextField(
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '0.0 – 5.0',
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.studentBlue),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('✅ Notas guardadas'), backgroundColor: AppColors.studentBlue),
                  );
                },
                child: const Text('Guardar notas'),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
        title,
        style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark),
      );
}

class _QuickActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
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
