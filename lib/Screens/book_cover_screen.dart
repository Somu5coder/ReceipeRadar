import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'login_screen.dart';

class BookCoverScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const BookCoverScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<BookCoverScreen> createState() => _BookCoverScreenState();
}

class _BookCoverScreenState extends State<BookCoverScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _openAnimation;
  late final AnimationController _introController;
  late final Animation<double> _introScale;
  late final Animation<double> _introFade;
  bool _isOpening = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    _openAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _introScale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _introController, curve: Curves.easeOutBack),
    );
    _introFade = CurvedAnimation(
      parent: _introController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _introController.dispose();
    super.dispose();
  }

  Future<void> _openBook() async {
    if (_isOpening) return;
    setState(() => _isOpening = true);
    await _controller.forward();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) => LoginScreen(
          themeMode: widget.themeMode,
          onToggleTheme: widget.onToggleTheme,
        ),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [Color(0xFF12100E), Color(0xFF1F1915)]
                : const [Color(0xFFF5EFE6), Color(0xFFEAE0D5)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: AnimatedBuilder(
                animation: _openAnimation,
                builder: (context, child) {
                  final angle = _openAnimation.value * (math.pi / 2.2);
                  return Transform(
                    alignment: Alignment.centerLeft,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.0012)
                      ..rotateY(-angle),
                    child: Opacity(
                      opacity: (1 - _openAnimation.value * 0.7).clamp(0.0, 1.0),
                      child: child,
                    ),
                  );
                },
                child: FadeTransition(
                  opacity: _introFade,
                  child: ScaleTransition(
                    scale: _introScale,
                    child: GestureDetector(
                      onTap: _openBook,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: AspectRatio(
                      aspectRatio: 0.72,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? const [Color(0xFF2B211B), Color(0xFF1A1410)]
                                : const [Color(0xFF5C2E14), Color(0xFF3D1D0C)],
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomLeft: Radius.circular(8),
                            topRight: Radius.circular(22),
                            bottomRight: Radius.circular(22),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 28,
                              offset: const Offset(10, 16),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Book spine
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 0,
                              width: 24,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.25),
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                            // Inner gold/copper frame
                            Positioned.fill(
                              left: 34,
                              top: 18,
                              right: 18,
                              bottom: 18,
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color(0xFFD4A373)
                                        .withValues(alpha: 0.55),
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: const Color(0xFFD4A373)
                                            .withValues(alpha: 0.15),
                                        border: Border.all(
                                          color: const Color(0xFFD4A373)
                                              .withValues(alpha: 0.5),
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.menu_book_rounded,
                                        size: 42,
                                        color: Color(0xFFE9C496),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    const Text(
                                      'BOOK OF',
                                      style: TextStyle(
                                        fontSize: 13,
                                        letterSpacing: 4,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFD4A373),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Recipes',
                                      style: TextStyle(
                                        fontSize: 38,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.5,
                                        color: Color(0xFFFFF8F0),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      'RecipeRadar Collection',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: const Color(0xFFFFF8F0)
                                            .withValues(alpha: 0.72),
                                      ),
                                    ),
                                    const Spacer(),
                                    FilledButton.icon(
                                      onPressed: _openBook,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: primary,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.auto_stories_rounded,
                                        size: 18,
                                      ),
                                      label: const Text(
                                        'Open Book',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
