import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const NadiaApp());

class NadiaApp extends StatelessWidget {
  const NadiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    return MaterialApp(
      title: 'Nadia Lovely - Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        useMaterial3: true,
        fontFamily: GoogleFonts.poppins().fontFamily,
        textTheme: base.copyWith(
          displayMedium: base.displayMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          bodyLarge: base.bodyLarge?.copyWith(height: 1.35),
          bodyMedium: base.bodyMedium?.copyWith(height: 1.35),
        ),
      ),
      home: const NadiaHome(),
    );
  }
}

class NadiaHome extends StatelessWidget {
  const NadiaHome({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 32, 32, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'hello,',
                    style: t.displayMedium!.copyWith(
                      fontSize: 34,
                      height: 0.8,
                      color: const Color(0xFF9BA1A6),
                    ),
                  ),
                  Text(
                    'you found me!',
                    style: t.displayMedium!.copyWith(
                      fontSize: 34,
                      color: const Color(0xFF9BA1A6),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _ProfileCard(
                    onFollowTap: () =>
                        _launchURL('https://www.linkedin.com/in/nadia-lovely/'),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    "nadia’s",
                    style: t.displayMedium!.copyWith(
                      fontSize: 30,
                      height: 0.4,
                      color: const Color(0xFF9BA1A6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "main quest now",
                    style: t.displayMedium!.copyWith(
                      fontSize: 30,
                      color: const Color(0xFF9BA1A6),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _QuestItem(
                    index: 1,
                    title: 'Student mode on',
                    body:
                        'Surviving fifth semester at SI ITS\nSide missions: deadlines, group projects, and caffeine management',
                  ),
                  const SizedBox(height: 14),
                  const _QuestItem(
                    index: 2,
                    title: 'Building cool stuff',
                    body:
                        'Front-end dev at MarinaChain and Product Engineer at Zero One Group aka: switching repos faster than my brain can keep up.',
                  ),
                  const SizedBox(height: 14),
                  const _QuestItem(
                    index: 3,
                    title: 'Community side quest',
                    body:
                        'Volunteering with Google Developer Group, meeting amazing people. Worth the XP.',
                  ),
                  const SizedBox(height: 14),
                  const _QuestItem(
                    index: 4,
                    title: 'Find novelty',
                    body:
                        'Exploring new things so life doesn’t feel like a loop. Current experiement: mountain summit, horse riding, and baking class',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Glass extends StatelessWidget {
  const Glass({
    super.key,
    required this.child,
    this.borderRadius = 24,
    this.padding = const EdgeInsets.all(16),
    this.blur = 20,
    this.opacity = 0.18,
    this.strokeOpacity = 0.35,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final double blur;
  final double opacity;
  final double strokeOpacity;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: Colors.white.withOpacity(opacity),
            border: Border.all(
              color: Colors.white.withOpacity(strokeOpacity),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.onFollowTap});
  final VoidCallback onFollowTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Glass(
      borderRadius: 32,
      padding: const EdgeInsets.all(14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: AspectRatio(
          aspectRatio: 4 / 7,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // === Gambar utama ===
              Positioned.fill(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..translate(-30.0, -60)
                    ..scale(1.35),
                  child: Image.asset(
                    'assets/images/nadia.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(190, 255, 255, 255),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nadia Lovely - 5026231007',
                        style: t.titleLarge!.copyWith(
                          fontSize: 19,
                          color: const Color(0xFF2F2F2F),
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Information Systems Student at SI ITS',
                        style: t.bodyMedium!.copyWith(
                          color: const Color(0x8A000000),
                          height: 1.1,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _stat(context, Icons.person_outline_rounded, '4390'),
                          const SizedBox(width: 14),
                          _stat(
                            context,
                            Icons.chat_bubble_outline_rounded,
                            '48',
                          ),
                          const Spacer(),
                          _FollowButton(onTap: onFollowTap),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _stat(BuildContext context, IconData icon, String value) {
  final t = Theme.of(context).textTheme;
  return Row(
    children: [
      Icon(icon, size: 20, color: Colors.black54),
      const SizedBox(width: 6),
      Text(
        value,
        style: t.bodyMedium!.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    ],
  );
}

class _FollowButton extends StatelessWidget {
  const _FollowButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Material(
      color: Colors.white,
      shape: const StadiumBorder(side: BorderSide(color: Color(0x1A000000))),
      elevation: 2, // efek 3D halus
      shadowColor: const Color(0x33000000),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Follow',
                style: t.labelLarge!.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.add, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuestItem extends StatelessWidget {
  const _QuestItem({
    required this.index,
    required this.title,
    required this.body,
  });

  final int index;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Glass(
          borderRadius: 10,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          opacity: 0.1,
          strokeOpacity: 0.9,
          child: Text(
            '$index',
            style: t.titleLarge!.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  textStyle: t.titleLarge,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(body, style: t.bodyLarge!.copyWith(color: Colors.black54)),
            ],
          ),
        ),
      ],
    );
  }
}
