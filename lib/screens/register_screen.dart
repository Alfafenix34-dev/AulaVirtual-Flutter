import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

// ══════════════════════════════════════════════════════════
//  RegisterScreen — Registro de usuario con validación
// ══════════════════════════════════════════════════════════

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey       = GlobalKey<FormState>();
  final _nameCtrl      = TextEditingController();
  final _lastNameCtrl  = TextEditingController();
  final _emailCtrl     = TextEditingController();
  final _docCtrl       = TextEditingController();
  final _passCtrl      = TextEditingController();
  final _confirmCtrl   = TextEditingController();

  String  _selectedRole     = '';
  bool    _obscurePass      = true;
  bool    _obscureConfirm   = true;
  bool    _acceptTerms      = false;
  bool    _loading          = false;
  int     _passwordStrength = 0;  // 0-4

  final List<String> _roles = ['Estudiante', 'Docente', 'Administrador'];

  void _evaluatePassword(String value) {
    int strength = 0;
    if (value.length >= 8) strength++;
    if (value.contains(RegExp(r'[A-Z]'))) strength++;
    if (value.contains(RegExp(r'[0-9]'))) strength++;
    if (value.contains(RegExp(r'[^A-Za-z0-9]'))) strength++;
    setState(() => _passwordStrength = strength);
  }

  Color get _strengthColor {
    switch (_passwordStrength) {
      case 1: return Colors.red;
      case 2: return Colors.orange;
      case 3: return Colors.amber;
      case 4: return Colors.green;
      default: return AppColors.divider;
    }
  }

  String get _strengthLabel {
    switch (_passwordStrength) {
      case 1: return 'Muy débil';
      case 2: return 'Débil';
      case 3: return 'Regular';
      case 4: return 'Segura ✓';
      default: return '';
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedRole.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Selecciona un rol'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Debes aceptar los términos y condiciones'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Cuenta creada exitosamente'),
        backgroundColor: AppColors.senaGreen,
      ),
    );
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _docCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear cuenta'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Encabezado
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.senaGreen,
                    AppColors.senaGreen.withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Crear cuenta en AulaVirtual',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Registro institucional — completa todos los campos',
                    style: GoogleFonts.dmSans(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── Datos personales ───────────────
                      _sectionTitle('Datos personales'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _buildField(_nameCtrl,     'Nombre',   Icons.person_outline,    minLen: 2)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildField(_lastNameCtrl, 'Apellido', Icons.person_outline,    minLen: 2)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildField(
                        _emailCtrl, 'Correo institucional',
                        Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        extraValidator: (v) =>
                            v != null && !v.contains('@') ? 'Correo inválido' : null,
                      ),
                      const SizedBox(height: 12),
                      _buildField(
                        _docCtrl, 'N° de documento',
                        Icons.badge_outlined,
                        keyboardType: TextInputType.number,
                        minLen: 6,
                      ),
                      const SizedBox(height: 20),

                      // ── Rol ────────────────────────────
                      _sectionTitle('Rol institucional'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: _roles.map((role) {
                          final isSelected = _selectedRole == role;
                          return ChoiceChip(
                            label: Text(role),
                            selected: isSelected,
                            selectedColor: AppColors.senaGreen,
                            labelStyle: GoogleFonts.dmSans(
                              color: isSelected ? Colors.white : AppColors.textDark,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setState(() => _selectedRole = role),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      // ── Contraseña ─────────────────────
                      _sectionTitle('Contraseña'),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _passCtrl,
                        obscureText: _obscurePass,
                        onChanged: _evaluatePassword,
                        decoration: InputDecoration(
                          labelText: 'Contraseña (mínimo 8 caracteres)',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePass
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () =>
                                setState(() => _obscurePass = !_obscurePass),
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Ingresa una contraseña';
                          if (v.length < 8) return 'Mínimo 8 caracteres';
                          return null;
                        },
                      ),
                      if (_passwordStrength > 0) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: _passwordStrength / 4,
                                  backgroundColor: AppColors.divider,
                                  valueColor: AlwaysStoppedAnimation(_strengthColor),
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _strengthLabel,
                              style: GoogleFonts.dmSans(
                                color: _strengthColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _confirmCtrl,
                        obscureText: _obscureConfirm,
                        decoration: InputDecoration(
                          labelText: 'Confirmar contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirm
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () =>
                                setState(() => _obscureConfirm = !_obscureConfirm),
                          ),
                        ),
                        validator: (v) {
                          if (v != _passCtrl.text) return 'Las contraseñas no coinciden';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // ── Términos ───────────────────────
                      Row(
                        children: [
                          Checkbox(
                            value: _acceptTerms,
                            activeColor: AppColors.senaGreen,
                            onChanged: (v) =>
                                setState(() => _acceptTerms = v ?? false),
                          ),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: GoogleFonts.dmSans(
                                  color: AppColors.textGrey,
                                  fontSize: 13,
                                ),
                                children: const [
                                  TextSpan(text: 'Acepto los '),
                                  TextSpan(
                                    text: 'Términos y Condiciones',
                                    style: TextStyle(
                                      color: AppColors.senaGreen,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: ' y la Política de Privacidad de AulaVirtual.'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // ── Botón registrar ────────────────
                      SizedBox(
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: _loading ? null : _submit,
                          icon: _loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : const Icon(Icons.person_add_outlined),
                          label: Text(_loading ? 'Creando cuenta...' : 'Crear cuenta'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            '¿Ya tienes cuenta? Iniciar sesión',
                            style: GoogleFonts.dmSans(
                              color: AppColors.senaGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: GoogleFonts.dmSans(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: AppColors.textGrey,
          letterSpacing: 0.5,
        ),
      );

  Widget _buildField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int minLen = 0,
    String? Function(String?)? extraValidator,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      validator: (v) {
        if (v == null || v.trim().isEmpty) return 'Campo requerido';
        if (minLen > 0 && v.trim().length < minLen) return 'Mínimo $minLen caracteres';
        return extraValidator?.call(v);
      },
    );
  }
}
