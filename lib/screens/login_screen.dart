import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'admin_shell.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen>
    with SingleTickerProviderStateMixin {
  final _codeController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMsg = '';
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  // The admin access code
  static const String _validCode = 'ADMIN2025';

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _focusNode.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _codeController.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() { _hasError = true; _errorMsg = 'Please enter the access code.'; });
      return;
    }

    setState(() { _isLoading = true; _hasError = false; });
    await Future.delayed(const Duration(milliseconds: 800));

    if (code == _validCode) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const AdminShell(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    } else {
      setState(() { _isLoading = false; _hasError = true; _errorMsg = 'Invalid access code. Please try again.'; });
      _shakeController.forward(from: 0);
      _codeController.clear();
      _focusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: Row(
        children: [
          // ── Left panel: branding ───────────────────────────
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.bgSidebar,
                border: Border(right: BorderSide(color: AppColors.border)),
              ),
              child: Stack(
                children: [
                  // Background grid pattern
                  CustomPaint(
                    painter: _GridPainter(),
                    size: Size.infinite,
                  ),
                  // Glow orb top-left
                  Positioned(
                    top: -100, left: -100,
                    child: Container(
                      width: 400, height: 400,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          AppColors.primary.withOpacity(0.12),
                          Colors.transparent,
                        ]),
                      ),
                    ),
                  ),
                  // Glow orb bottom-right
                  Positioned(
                    bottom: -80, right: -80,
                    child: Container(
                      width: 300, height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          AppColors.secondary.withOpacity(0.10),
                          Colors.transparent,
                        ]),
                      ),
                    ),
                  ),
                  // Content
                  Padding(
                    padding: const EdgeInsets.all(52),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo
                        Row(children: [
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppColors.primary, AppColors.secondary],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.local_hospital_rounded, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ClinicAdmin', style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18, fontWeight: FontWeight.w700,
                                fontFamily: 'Cairo',
                              )),
                              Text('Doctor Booking Platform', style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11, fontFamily: 'Cairo',
                              )),
                            ],
                          ),
                        ]),

                        const Spacer(),

                        // Main headline
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                          ),
                          child: const Text('ADMIN CONTROL CENTER', style: TextStyle(
                            color: AppColors.primary, fontSize: 10,
                            fontWeight: FontWeight.w700, letterSpacing: 2,
                            fontFamily: 'Cairo',
                          )),
                        ),
                        const SizedBox(height: 20),
                        const Text('Manage your\nclinic platform.', style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 42, fontWeight: FontWeight.w800,
                          fontFamily: 'Cairo', height: 1.15,
                        )),
                        const SizedBox(height: 16),
                        const Text(
                          'Full control over doctors, appointments,\nand platform analytics — all in one place.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14, fontFamily: 'Cairo', height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 48),

                        // Stats row

                        const Spacer(),

                        // Footer note
                        Row(children: [
                          const Icon(Icons.lock_outline_rounded, size: 13, color: AppColors.textMuted),
                          const SizedBox(width: 6),
                          const Text('Restricted access. Authorized personnel only.', style: TextStyle(
                            color: AppColors.textMuted, fontSize: 11, fontFamily: 'Cairo',
                          )),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Right panel: login form ────────────────────────
          Expanded(
            flex: 4,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(48),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      const Text('Admin Access', style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 28, fontWeight: FontWeight.w800,
                        fontFamily: 'Cairo',
                      )),
                      const SizedBox(height: 6),
                      const Text('Enter your access code to continue.', style: TextStyle(
                        color: AppColors.textSecondary, fontSize: 13, fontFamily: 'Cairo',
                      )),
                      const SizedBox(height: 40),

                      // Code field
                      const Text('Access Code', style: TextStyle(
                        color: AppColors.textSecondary, fontSize: 12,
                        fontWeight: FontWeight.w600, fontFamily: 'Cairo',
                        letterSpacing: 0.4,
                      )),
                      const SizedBox(height: 8),
                      AnimatedBuilder(
                        animation: _shakeAnimation,
                        builder: (context, child) {
                          final offset = _hasError
                              ? 8 * (0.5 - (_shakeAnimation.value - 0.5).abs())
                              : 0.0;
                          return Transform.translate(
                            offset: Offset(offset * 8, 0),
                            child: child,
                          );
                        },
                        child: TextField(
                          controller: _codeController,
                          focusNode: _focusNode,
                          autofocus: true,
                          obscureText: true,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontFamily: 'Cairo',
                            fontSize: 18,
                            letterSpacing: 4,
                            fontWeight: FontWeight.w700,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                            LengthLimitingTextInputFormatter(20),
                          ],
                          onSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            hintStyle: const TextStyle(
                              color: AppColors.textMuted,
                              letterSpacing: 4, fontSize: 18,
                            ),
                            prefixIcon: const Padding(
                              padding: EdgeInsets.only(left: 16, right: 12),
                              child: Icon(Icons.vpn_key_rounded, color: AppColors.textMuted, size: 20),
                            ),
                            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
                            filled: true,
                            fillColor: AppColors.bgCard,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: _hasError ? AppColors.danger : AppColors.border,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: _hasError ? AppColors.danger : AppColors.primary,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Error message
                      AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        child: _hasError
                            ? Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Row(children: [
                                  const Icon(Icons.error_outline_rounded, color: AppColors.danger, size: 14),
                                  const SizedBox(width: 6),
                                  Text(_errorMsg, style: const TextStyle(
                                    color: AppColors.danger, fontSize: 12, fontFamily: 'Cairo',
                                  )),
                                ]),
                              )
                            : const SizedBox.shrink(),
                      ),

                      const SizedBox(height: 28),

                      // Submit button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20, height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Enter Dashboard', style: TextStyle(
                                      color: Colors.white, fontSize: 14,
                                      fontWeight: FontWeight.w700, fontFamily: 'Cairo',
                                    )),
                                    SizedBox(width: 8),
                                    Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                                  ],
                                ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Divider
                      Row(children: [
                        Expanded(child: Divider(color: AppColors.border)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text('v1.0.0', style: TextStyle(
                            color: AppColors.textMuted, fontSize: 11, fontFamily: 'Cairo',
                          )),
                        ),
                        Expanded(child: Divider(color: AppColors.border)),
                      ]),

                      const SizedBox(height: 24),

                      // Info box
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.bgCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info_outline_rounded, color: AppColors.textMuted, size: 15),
                            const SizedBox(width: 10),
                            const Expanded(child: Text(
                              'Access codes are issued by the system administrator. Contact your IT team if you need access.',
                              style: TextStyle(
                                color: AppColors.textMuted, fontSize: 11,
                                fontFamily: 'Cairo', height: 1.5,
                              ),
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Background grid painter ───────────────────────────────────

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border.withOpacity(0.4)
      ..strokeWidth = 0.5;

    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
