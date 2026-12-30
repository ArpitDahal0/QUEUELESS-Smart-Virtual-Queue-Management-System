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

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _controller.forward();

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
            double circleP = _progress(0.0, 0.30, Curves.easeOutCubic);
            double ringP = _progress(0.25, 0.55, Curves.easeInOutCubic);
            double morphP = _progress(0.50, 0.70, Curves.easeInOutCubic);
            double ticketP = _progress(0.62, 0.80, Curves.easeOutCubic);
            double lineP = _progress(0.72, 0.84, Curves.easeOutCubic);
            double lineFade = 1 - _progress(0.88, 0.98, Curves.easeIn);
            double wordP = _progress(0.78, 0.92, Curves.easeOutCubic);
            double taglineP = _progress(0.90, 1.0, Curves.easeOut);

            double boxSize = 110 * circleP;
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

class TicketPainter extends CustomPainter {
  final double progress;

  const TicketPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    final ticketWidth = size.width * progress;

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

    if (progress < 0.6) return;
    final detailP = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);

    final navyPaint = Paint()..color = AppColors.navy;
    canvas.drawCircle(Offset(centerX - ticketWidth / 2, centerY), 4, navyPaint);
    canvas.drawCircle(Offset(centerX + ticketWidth / 2, centerY), 4, navyPaint);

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

    canvas.drawCircle(Offset(centerX + 10, centerY - 6), 1.2, navyPaint);
    canvas.drawCircle(Offset(centerX + 10, centerY), 1.2, navyPaint);
    canvas.drawCircle(Offset(centerX + 10, centerY + 6), 1.2, navyPaint);
  }

  @override
  bool shouldRepaint(TicketPainter oldDelegate) => true;
}
