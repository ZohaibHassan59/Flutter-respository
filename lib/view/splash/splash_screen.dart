
import 'package:flutter/material.dart';
import 'package:movie_app/services/splash/splash_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  SplashServices splashServices =SplashServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashServices.initialScreen(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Movie App",style: TextStyle(fontSize: 50),),),
    );
  }
}


// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:movie_app/services/splash/splash_services.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   SplashServices splashServices = SplashServices();
//
//   late AnimationController _filmStripController;
//   late AnimationController _logoController;
//   late AnimationController _glowController;
//   late AnimationController _taglineController;
//   late AnimationController _particleController;
//
//   late Animation<double> _logoScale;
//   late Animation<double> _logoOpacity;
//   late Animation<double> _glowPulse;
//   late Animation<Offset> _taglineSlide;
//   late Animation<double> _taglineOpacity;
//   late Animation<double> _filmStripOpacity;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Film strip background animation
//     _filmStripController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 6),
//     )..repeat();
//
//     _filmStripOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _filmStripController,
//         curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
//       ),
//     );
//
//     // Logo entrance animation
//     _logoController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1400),
//     );
//
//     _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
//       CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
//     );
//
//     _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _logoController,
//         curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
//       ),
//     );
//
//     // Glow pulse animation
//     _glowController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2000),
//     )..repeat(reverse: true);
//
//     _glowPulse = Tween<double>(begin: 0.6, end: 1.0).animate(
//       CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
//     );
//
//     // Tagline slide-up animation
//     _taglineController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//
//     _taglineSlide = Tween<Offset>(
//       begin: const Offset(0, 0.5),
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(parent: _taglineController, curve: Curves.easeOutCubic),
//     );
//
//     _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _taglineController, curve: Curves.easeIn),
//     );
//
//     // Particle animation
//     _particleController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 4),
//     )..repeat();
//
//     // Sequence the animations
//     _logoController.forward();
//     Future.delayed(const Duration(milliseconds: 900), () {
//       if (mounted) _taglineController.forward();
//     });
//
//     splashServices.initialScreen(context);
//   }
//
//   @override
//   void dispose() {
//     _filmStripController.dispose();
//     _logoController.dispose();
//     _glowController.dispose();
//     _taglineController.dispose();
//     _particleController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF080808),
//       body: Stack(
//         children: [
//           // Cinematic background gradient
//           Container(
//             decoration: const BoxDecoration(
//               gradient: RadialGradient(
//                 center: Alignment(0, -0.2),
//                 radius: 1.2,
//                 colors: [
//                   Color(0xFF1A0A00),
//                   Color(0xFF0D0500),
//                   Color(0xFF080808),
//                 ],
//               ),
//             ),
//           ),
//
//           // Film grain texture overlay
//           AnimatedBuilder(
//             animation: _filmStripController,
//             builder: (context, child) {
//               return Opacity(
//                 opacity: 0.03,
//                 child: CustomPaint(
//                   painter: GrainPainter(_filmStripController.value),
//                   size: MediaQuery.of(context).size,
//                 ),
//               );
//             },
//           ),
//
//           // Decorative film strip — left
//           Positioned(
//             left: 0,
//             top: 0,
//             bottom: 0,
//             child: AnimatedBuilder(
//               animation: _filmStripController,
//               builder: (context, child) {
//                 return Opacity(
//                   opacity: 0.12,
//                   child: _FilmStripPainterWidget(
//                     scrollOffset: _filmStripController.value,
//                     color: const Color(0xFFFF6B00),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           // Decorative film strip — right
//           Positioned(
//             right: 0,
//             top: 0,
//             bottom: 0,
//             child: AnimatedBuilder(
//               animation: _filmStripController,
//               builder: (context, child) {
//                 return Opacity(
//                   opacity: 0.12,
//                   child: _FilmStripPainterWidget(
//                     scrollOffset: 1.0 - _filmStripController.value,
//                     color: const Color(0xFFFF6B00),
//                     reverse: true,
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           // Floating particles
//           AnimatedBuilder(
//             animation: _particleController,
//             builder: (context, child) {
//               return CustomPaint(
//                 painter: ParticlePainter(_particleController.value),
//                 size: MediaQuery.of(context).size,
//               );
//             },
//           ),
//
//           // Main content
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Logo container
//                 AnimatedBuilder(
//                   animation: Listenable.merge([_logoController, _glowController]),
//                   builder: (context, child) {
//                     return Opacity(
//                       opacity: _logoOpacity.value,
//                       child: Transform.scale(
//                         scale: _logoScale.value,
//                         child: Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             // Outer glow ring
//                             Container(
//                               width: 160 * _glowPulse.value,
//                               height: 160 * _glowPulse.value,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: const Color(0xFFFF6B00)
//                                         .withOpacity(0.15 * _glowPulse.value),
//                                     blurRadius: 60,
//                                     spreadRadius: 20,
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//                             // Icon circle
//                             Container(
//                               width: 110,
//                               height: 110,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 gradient: const LinearGradient(
//                                   begin: Alignment.topLeft,
//                                   end: Alignment.bottomRight,
//                                   colors: [
//                                     Color(0xFFFF8C00),
//                                     Color(0xFFFF3D00),
//                                   ],
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: const Color(0xFFFF6B00)
//                                         .withOpacity(0.5),
//                                     blurRadius: 30,
//                                     spreadRadius: 4,
//                                   ),
//                                 ],
//                               ),
//                               child: const Icon(
//                                 Icons.movie_filter_rounded,
//                                 size: 52,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//
//                 const SizedBox(height: 32),
//
//                 // App name with letter spacing
//                 AnimatedBuilder(
//                   animation: _logoController,
//                   builder: (context, child) {
//                     return Opacity(
//                       opacity: _logoOpacity.value,
//                       child: ShaderMask(
//                         shaderCallback: (bounds) => const LinearGradient(
//                           colors: [
//                             Color(0xFFFFFFFF),
//                             Color(0xFFFF8C00),
//                             Color(0xFFFFFFFF),
//                           ],
//                           stops: [0.0, 0.5, 1.0],
//                         ).createShader(bounds),
//                         child: const Text(
//                           'CINEVERSE',
//                           style: TextStyle(
//                             fontSize: 38,
//                             fontWeight: FontWeight.w900,
//                             letterSpacing: 10,
//                             color: Colors.white,
//                             fontFamily: 'serif',
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//
//                 const SizedBox(height: 8),
//
//                 // Golden divider line
//                 AnimatedBuilder(
//                   animation: _logoController,
//                   builder: (context, child) {
//                     return Opacity(
//                       opacity: _logoOpacity.value,
//                       child: Container(
//                         width: 180,
//                         height: 1,
//                         decoration: const BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.transparent,
//                               Color(0xFFFF8C00),
//                               Colors.transparent,
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 // Tagline
//                 SlideTransition(
//                   position: _taglineSlide,
//                   child: FadeTransition(
//                     opacity: _taglineOpacity,
//                     child: const Text(
//                       'YOUR STORY. YOUR SCREEN.',
//                       style: TextStyle(
//                         fontSize: 11,
//                         letterSpacing: 4,
//                         color: Color(0xFFFF8C00),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Bottom loading indicator
//           Positioned(
//             bottom: 60,
//             left: 0,
//             right: 0,
//             child: FadeTransition(
//               opacity: _taglineOpacity,
//               child: Column(
//                 children: [
//                   SizedBox(
//                     width: 120,
//                     child: LinearProgressIndicator(
//                       backgroundColor: Colors.white10,
//                       valueColor: const AlwaysStoppedAnimation<Color>(
//                         Color(0xFFFF6B00),
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   const Text(
//                     'Loading...',
//                     style: TextStyle(
//                       color: Colors.white24,
//                       fontSize: 11,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ──────────────────────────────────────────────
// // Film Strip Widget
// // ──────────────────────────────────────────────
//
// class _FilmStripPainterWidget extends StatelessWidget {
//   final double scrollOffset;
//   final Color color;
//   final bool reverse;
//
//   const _FilmStripPainterWidget({
//     required this.scrollOffset,
//     required this.color,
//     this.reverse = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       painter: FilmStripPainter(
//         scrollOffset: scrollOffset,
//         color: color,
//         reverse: reverse,
//       ),
//       size: const Size(36, double.infinity),
//     );
//   }
// }
//
// class FilmStripPainter extends CustomPainter {
//   final double scrollOffset;
//   final Color color;
//   final bool reverse;
//
//   FilmStripPainter({
//     required this.scrollOffset,
//     required this.color,
//     this.reverse = false,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5;
//
//     final fillPaint = Paint()
//       ..color = color.withOpacity(0.3)
//       ..style = PaintingStyle.fill;
//
//     // Draw film strip border
//     canvas.drawRect(
//       Rect.fromLTWH(0, 0, size.width, size.height),
//       paint,
//     );
//
//     // Draw film perforations
//     const holeHeight = 20.0;
//     const holeWidth = 10.0;
//     const holeSpacing = 30.0;
//     final totalHeight = size.height + holeSpacing;
//     final offset = (scrollOffset * holeSpacing) % holeSpacing;
//
//     for (double y = -holeSpacing + offset;
//     y < totalHeight;
//     y += holeSpacing) {
//       final holeRect = RRect.fromRectAndRadius(
//         Rect.fromLTWH(
//           (size.width - holeWidth) / 2,
//           y,
//           holeWidth,
//           holeHeight,
//         ),
//         const Radius.circular(3),
//       );
//       canvas.drawRRect(holeRect, fillPaint);
//       canvas.drawRRect(holeRect, paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(FilmStripPainter oldDelegate) =>
//       oldDelegate.scrollOffset != scrollOffset;
// }
//
// // ──────────────────────────────────────────────
// // Particle Painter
// // ──────────────────────────────────────────────
//
// class ParticlePainter extends CustomPainter {
//   final double progress;
//
//   ParticlePainter(this.progress);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final random = math.Random(42);
//     final paint = Paint()..style = PaintingStyle.fill;
//
//     for (int i = 0; i < 30; i++) {
//       final baseX = random.nextDouble() * size.width;
//       final baseY = random.nextDouble() * size.height;
//       final speed = 0.3 + random.nextDouble() * 0.7;
//       final particleProgress = (progress * speed + random.nextDouble()) % 1.0;
//
//       final x = baseX;
//       final y = baseY - particleProgress * 80;
//       final opacity = (math.sin(particleProgress * math.pi) * 0.4)
//           .clamp(0.0, 1.0);
//
//       paint.color =
//           const Color(0xFFFF6B00).withOpacity(opacity * 0.5);
//       canvas.drawCircle(
//         Offset(x, y),
//         1.0 + random.nextDouble() * 2,
//         paint,
//       );
//     }
//   }
//
//   @override
//   bool shouldRepaint(ParticlePainter oldDelegate) =>
//       oldDelegate.progress != progress;
// }
//
// // ──────────────────────────────────────────────
// // Film Grain Painter
// // ──────────────────────────────────────────────
//
// class GrainPainter extends CustomPainter {
//   final double seed;
//
//   GrainPainter(this.seed);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final random = math.Random((seed * 1000).toInt());
//     final paint = Paint()
//       ..color = Colors.white
//       ..strokeWidth = 1;
//
//     for (int i = 0; i < 800; i++) {
//       final x = random.nextDouble() * size.width;
//       final y = random.nextDouble() * size.height;
//       canvas.drawCircle(Offset(x, y), 0.5, paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(GrainPainter oldDelegate) => oldDelegate.seed != seed;
// }