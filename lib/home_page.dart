import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'pixel_tracker.dart';
import 'responsive.dart';
import 'theme.dart';
import 'package:marquee/marquee.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  
  @override
  Widget build(BuildContext context) {
    PixelTracker.fireEvent('PageView');
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The Moving Text Box and Tiny Logo
            Container(
              height: 40,
              width: double.infinity,
              color: Colors.transparent, 
              margin: const EdgeInsets.only(top: 10), // A little breathing room at the top
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // The Tiny Blended Logo
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.webp',
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                        // SAFETY NET: If the image fails, show a tiny icon instead of crashing
                        errorBuilder: (context, error, stackTrace) => 
                            const Icon(Icons.shopping_bag, size: 24, color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10), // Clean gap

                  // The Moving Text Box
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        PixelTracker.fireEvent('Lead'); 
                        
                        String storeLink = 'https://jointrybe.com';
                        if (defaultTargetPlatform == TargetPlatform.iOS) {
                          storeLink = 'https://apps.apple.com/us/app/trybe-creators/id6759299465';
                        } else if (defaultTargetPlatform == TargetPlatform.android) {
                          storeLink = 'https://play.google.com/store/apps/details?id=com.trybe.creator.app&hl=en';
                        }

                        final Uri url = Uri.parse(storeLink);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url, mode: LaunchMode.externalApplication);
                        }
                      },
                      child: Marquee(
                        text: 'Are you an influencer? 🚀 Create your own personalized storefront and monetize your style. Click here to get the Trybe app!',
                        style: const TextStyle(
                          fontSize: 16, 
                          fontWeight: FontWeight.w600, 
                          color: Colors.black, 
                        ),
                        scrollAxis: Axis.horizontal,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        blankSpace: 100.0, 
                        velocity: 40.0, 
                        startPadding: 10.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            _buildNavBar(context), //
            _buildHero(context),
            _buildTrustStrip(context),
            _buildHowItWorks(context),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }
    


  // ─── NavBar ──────────────────────────────────────────────────────────────────

  Widget _buildNavBar(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBg.withAlpha(240),
        border: const Border(
          bottom: BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal, // This allows it to swipe left/right on small screens!
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            SingleChildScrollView(
              child: Row(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppGradients.buttonGradient.createShader(bounds),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppGradients.buttonGradient.createShader(bounds),
                    child: Text(
                      'Gateway Finds',
                      style: AppTextStyles.heading3.copyWith(
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        
            // Nav links / mobile menu
            if (isMobile)
              IconButton(
                icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                onPressed: () => _openMobileMenu(context),
              )
            else
              Row(
                children: [
                  _NavLink(label: 'All Finds'),
                  _NavLink(label: 'Tech'),
                  _NavLink(label: 'Fashion'),
                  _NavLink(label: 'Home'),
                  _NavLink(label: 'How It Works'),
                  _NavLink(label: 'About'),
                  const SizedBox(width: 20),
                  _GradientButton(
                    label: 'Shop Temu Now  🔥',
                    onPressed: () => Navigator.pushNamed(context, '/shop'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.lightCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textMuted.withAlpha(80),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              ...[
                'All Finds',
                'Tech',
                'Fashion',
                'Home',
                'How It Works',
                'About',
              ].map(
                (label) => ListTile(
                  title: Text(label, style: AppTextStyles.navLink),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                  onTap: () => Navigator.pop(context),
                ),
              ),
              Divider(color: AppColors.glassBorder),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: _GradientButton(
                    label: 'Shop Temu Now  🔥',
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/shop');
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Hero ────────────────────────────────────────────────────────────────────

  Widget _buildHero(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final titleSize = isMobile ? 30.0 : (isTablet ? 38.0 : 48.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: isMobile ? 50 : 80,
      ),
      decoration: const BoxDecoration(
        gradient: AppGradients.heroGradient,
      ),
      child: Stack(
        children: [
          // Decorative floating circles
          Positioned(
            top: -40,
            right: -20,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                final value = _floatController.value;
                return Transform.translate(
                  offset: Offset(0, math.sin(value * math.pi) * 12),
                  child: child,
                );
              },
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.hotPink.withAlpha(15),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -40,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                final value = _floatController.value;
                return Transform.translate(
                  offset: Offset(math.sin(value * math.pi) * 8, 0),
                  child: child,
                );
              },
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.electricPurple.withAlpha(12),
                ),
              ),
            ),
          ),

          // Content
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                children: [
                  // Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.hotPink.withAlpha(15),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(
                        color: AppColors.hotPink.withAlpha(40),
                      ),
                    ),
                    child: Text(
                      '✨ Curated by Influencers, For You',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.hotPink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Title
                  Text(
                    'Curated Finds.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.heading1.copyWith(
                      fontSize: titleSize,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppGradients.buttonGradient.createShader(bounds),
                    child: Text(
                      'Unbeatable Deals. 🔥',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading1.copyWith(
                        fontSize: titleSize,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Subtitle
                  Text(
                    isMobile
                        ? 'Browse our handpicked products distraction-free.\nEach image is a direct, verified gateway.'
                        : 'Browse our handpicked products distraction-free. Each image is a\ndirect, verified gateway. See the real deal only when you click.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 36),

                  // CTA
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      final scale =
                          1.0 + (_pulseController.value * 0.03);
                      return Transform.scale(scale: scale, child: child);
                    },
                    child: _GradientButton(
                      label: 'Start Shopping Now  →',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/shop'),
                      large: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Trust Strip ─────────────────────────────────────────────────────────────

  Widget _buildTrustStrip(BuildContext context) {
    final items = [
      ('Safe Gateway', Icons.shield_outlined, AppColors.neonCyan),
      ('Curated Finds', Icons.workspace_premium_outlined, AppColors.gold),
      ('Tracking Verified', Icons.verified_outlined, AppColors.hotPink),
      ('Made For You', Icons.favorite_border, AppColors.coral),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 24,
        runSpacing: 24,
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          return _TrustItem(
            label: item.$1,
            icon: item.$2,
            color: item.$3,
            delay: i * 200,
          );
        }).toList(),
      ),
    );
  }

  // ─── How It Works ────────────────────────────────────────────────────────────

  Widget _buildHowItWorks(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final steps = [
      (
        '1',
        'Discover',
        'Find your favorite find from our curated collection',
        Icons.search,
      ),
      (
        '2',
        'Secure Click',
        'Tap through our verified gateway link',
        Icons.touch_app,
      ),
      (
        '3',
        'Deal Found',
        'Complete your purchase on Temu at the best price',
        Icons.celebration,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: 56,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightCard,
        border: Border(
          top: BorderSide(color: AppColors.glassBorder, width: 0.5),
          bottom: BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
      ),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                AppGradients.buttonGradient.createShader(bounds),
            child: Text(
              'How It Works',
              style: AppTextStyles.heading2.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '3 simple steps to your best deal',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 40),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 24,
            children: steps
                .map(
                  (s) => _StepCard(
                    number: s.$1,
                    title: s.$2,
                    subtitle: s.$3,
                    icon: s.$4,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  // ─── Footer ──────────────────────────────────────────────────────────────────

  Widget _buildFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _FooterIcon(Icons.tiktok),
              _FooterIcon(Icons.camera_alt_outlined),
              _FooterIcon(Icons.play_circle_outline),
              _FooterIcon(Icons.alternate_email),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Made with 💕 by Gateway Finds',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 4),
          Text(
            '© 2026 Gateway Finds. Not affiliated with Temu.',
            style: AppTextStyles.caption.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// ─── Reusable Widgets ──────────────────────────────────────────────────────────

class _NavLink extends StatefulWidget {
  final String label;
  const _NavLink({required this.label});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: AppTextStyles.navLink.copyWith(
            color: _hovered ? AppColors.hotPink : AppColors.textSecondary,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

class _GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool large;

  const _GradientButton({
    required this.label,
    required this.onPressed,
    this.large = false,
  });

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: widget.large ? 32 : 22,
            vertical: widget.large ? 18 : 14,
          ),
          decoration: BoxDecoration(
            gradient: AppGradients.buttonGradient,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            boxShadow: _hovered ? AppShadows.glowPink : AppShadows.glowPurple,
          ),
          transform: _hovered
              ? (Matrix4.identity()..scaleByDouble(1.04, 1.04, 1.0, 1.0))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          child: Text(
            widget.label,
            style: AppTextStyles.button.copyWith(
              fontSize: widget.large ? 16 : 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _TrustItem extends StatefulWidget {
  final String label;
  final IconData icon;
  final Color color;
  final int delay;

  const _TrustItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.delay,
  });

  @override
  State<_TrustItem> createState() => _TrustItemState();
}

class _TrustItemState extends State<_TrustItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _bounce;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _bounce = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _controller.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: AppShadows.cardShadow,
      ),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _bounce,
            builder: (context, child) => Transform.translate(
              offset: Offset(0, _bounce.value),
              child: child,
            ),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.color.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, size: 26, color: widget.color),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.label,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyBold.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatefulWidget {
  final String number;
  final String title;
  final String subtitle;
  final IconData icon;

  const _StepCard({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  State<_StepCard> createState() => _StepCardState();
}

class _StepCardState extends State<_StepCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        width: 260,
        padding: const EdgeInsets.all(24),
        transform: _hovered
            ? (Matrix4.identity()..translateByDouble(0.0, -4.0, 0.0, 1.0))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: AppColors.lightBg,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: _hovered ? AppColors.hotPink.withAlpha(80) : AppColors.glassBorder,
          ),
          boxShadow: _hovered ? AppShadows.glowPink : AppShadows.cardShadow,
        ),
        child: Column(
          children: [
            // Gradient circle icon
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                gradient: AppGradients.buttonGradient,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(widget.icon, color: Colors.white, size: 22),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: 8),
            Text(
              widget.subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption.copyWith(height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterIcon extends StatefulWidget {
  final IconData icon;
  const _FooterIcon(this.icon);

  @override
  State<_FooterIcon> createState() => _FooterIconState();
}

class _FooterIconState extends State<_FooterIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.hotPink.withAlpha(15) : AppColors.glassBg,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: Icon(
          widget.icon,
          size: 20,
          color: _hovered ? AppColors.hotPink : AppColors.textMuted,
        ),
      ),
    );
  }
}
