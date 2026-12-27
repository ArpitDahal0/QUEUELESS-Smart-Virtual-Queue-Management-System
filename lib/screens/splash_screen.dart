import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../utils/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;

  // One controller = one clock that runs from 0.0 to 1.0
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // The animation takes 3 seconds
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _controller.forward();

    // Hold the final logo for 0.4 seconds, then go to the welcome screen
    _timer = Timer(const Duration(milliseconds: 3400), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.welcome);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Helper: gives a number from 0.0 to 1.0 for ONE part of the animation.
  // Example: _progress(0.3, 0.6, ...) starts at 30% of the 3 seconds
  // and finishes at 60%.
  double _progress(double start, double end, Curve curve) {
    return Interval(start, end, curve: curve).transform(_controller.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            // ----- Timeline (each number is a part of the 3 seconds) -----
            // 1. navy circle grows from a point
            double circleP = _progress(0.0, 0.30, Curves.easeOutCubic);
            // 2. blue ring draws itself
            double ringP = _progress(0.25, 0.55, Curves.easeInOutCubic);
            // 3. circle morphs into a rounded square
            double morphP = _progress(0.50, 0.70, Curves.easeInOutCubic);
            // 4. ticket opens from the centre
            double ticketP = _progress(0.62, 0.80, Curves.easeOutCubic);
            // 5. thin line draws out, then fades
            double lineP = _progress(0.72, 0.84, Curves.easeOutCubic);
            double lineFade = 1 - _progress(0.88, 0.98, Curves.easeIn);
            // 6. wordmark opens from the centre
            double wordP = _progress(0.78, 0.92, Curves.easeOutCubic);
            // 7. tagline fades in
            double taglineP = _progress(0.90, 1.0, Curves.easeOut);

            // Size of the navy shape: grows from 0 to 110
            double boxSize = 110 * circleP;

            // Corner radius: 55 makes a circle, 28 makes a rounded square
            double cornerRadius = 55 - 27 * morphP;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 164,
                    height: 164,
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 110,
                        height: 110,
                        child: Center(
                          child: Container(
                            width: boxSize,
                            height: boxSize,
                            decoration: BoxDecoration(
                              color: AppColors.navy,
                              borderRadius: BorderRadius.circular(cornerRadius),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 78,
                                  height: 78,
                                  child: CircularProgressIndicator(
                                    value: ringP * 0.75,
                                    strokeWidth: 6,
                                    color: AppColors.primaryBlue,
                                    backgroundColor: Colors.transparent,
                                  ),
                                ),
                                CustomPaint(
                                  size: const Size(44, 30),
                                  painter: TicketPainter(progress: ticketP),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 208,
                    height: 2,
                    child: Opacity(
                      opacity: lineFade.clamp(0.0, 1.0),
                      child: Center(
                        child: Container(
                          width: 200 * lineP,
                          height: 2,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRect(
                    child: Align(
                      alignment: Alignment.center,
                      widthFactor: wordP,
                      child: Text(
                        'QUEUELESS',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Opacity(
                    opacity: taglineP.clamp(0.0, 1.0),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 320),
                      child: Text(
                        'Smart Virtual Queue Management System',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: AppColors.primaryBlue),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// This class draws the ticket using simple shapes.
// CustomPainter lets us draw directly on the screen with a canvas.
class TicketPainter extends CustomPainter {
  final double progress; // 0 = nothing, 1 = full ticket

  const TicketPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    // Nothing to draw yet
    if (progress <= 0) return;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // The ticket width grows from 0 to full, so it opens from the centre
    final ticketWidth = size.width * progress;

    // 1. White rounded rectangle = the ticket body
    final bodyPaint = Paint()..color = Colors.white;
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, centerY),
        width: ticketWidth,
        height: size.height,
      ),
      const Radius.circular(5),
    );
    canvas.drawRRect(body, bodyPaint);

    // The details appear only when the ticket is almost fully open
    if (progress < 0.6) return;
    final detailP = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);

    // 2. Two navy circles on the left and right edge = the ticket notches
    final navyPaint = Paint()..color = AppColors.navy;
    canvas.drawCircle(Offset(centerX - ticketWidth / 2, centerY), 4, navyPaint);
    canvas.drawCircle(Offset(centerX + ticketWidth / 2, centerY), 4, navyPaint);

    // 3. Two short navy lines = the text lines on the ticket
    final linePaint = Paint()
      ..color = AppColors.navy
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(centerX - 14, centerY - 3),
      Offset(centerX - 14 + 16 * detailP, centerY - 3),
      linePaint,
    );
    canvas.drawLine(
      Offset(centerX - 14, centerY + 4),
      Offset(centerX - 14 + 10 * detailP, centerY + 4),
      linePaint,
    );

    // 4. Three small dots = the dashed tear line
    canvas.drawCircle(Offset(centerX + 10, centerY - 6), 1.2, navyPaint);
    canvas.drawCircle(Offset(centerX + 10, centerY), 1.2, navyPaint);
    canvas.drawCircle(Offset(centerX + 10, centerY + 6), 1.2, navyPaint);
  }

  // Redraw every time the animation changes
  @override
  bool shouldRepaint(TicketPainter oldDelegate) => true;
}
