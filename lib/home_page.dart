import 'package:flutter/material.dart';
import 'responsive.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Facebook Pixel / TikTok Pixel / Meta Pixel PageView event fires here later

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNavBar(context),
            _buildHero(context),
            _buildTrustStrip(),
            _buildHowItWorks(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBar(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: 20,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.shopping_bag_outlined, size: 26),
              SizedBox(width: 8),
              Text(
                'Gateway Finds',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu),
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
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/shop'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  icon: const Text('Shop Temu Now'),
                  label: const Icon(Icons.arrow_forward, size: 16),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: const Text('All Finds'), onTap: () {}),
            ListTile(title: const Text('Tech'), onTap: () {}),
            ListTile(title: const Text('Fashion'), onTap: () {}),
            ListTile(title: const Text('Home'), onTap: () {}),
            ListTile(title: const Text('How It Works'), onTap: () {}),
            ListTile(title: const Text('About'), onTap: () {}),
            const Divider(),
            ListTile(
              title: const Text(
                'Shop Temu Now',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/shop');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final titleSize = isMobile
        ? 26.0
        : (Responsive.isTablet(context) ? 32.0 : 36.0);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 24,
        vertical: isMobile ? 40 : 60,
      ),
      alignment: Alignment.center,
      child: Column(
        children: [
          Text(
            'Curated Finds. Prices Not Disclosed.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: titleSize, fontWeight: FontWeight.bold),
          ),
          Text(
            'Explore Our Gateway to Temu Deals.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: titleSize, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            isMobile
                ? 'Browse our handpicked products distraction-free. Each image is a direct, verified gateway.'
                : 'Browse our handpicked products distraction-free. Each image is a\ndirect, verified gateway. See the real deal only when you click.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/shop'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            ),
            child: const Text('Start Shopping Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildTrustStrip() {
    final items = [
      ('Safe Gateway', Icons.shield_outlined),
      ('Curated Finds', Icons.workspace_premium_outlined),
      ('Tracking Verified', Icons.verified_outlined),
      ('Made For You', Icons.favorite_border),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 40,
        runSpacing: 20,
        children: items
            .map(
              (item) => Column(
                children: [
                  Icon(item.$2, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    item.$1,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildHowItWorks() {
    final steps = [
      ('1', 'Discover', 'Find your favorite find'),
      ('2', 'Secure Click', 'Gateway link active'),
      ('3', 'Deal Found', 'Complete on Temu'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 40,
        runSpacing: 20,
        children: steps
            .map(
              (s) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(child: Text(s.$1)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.$2,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(s.$3, style: const TextStyle(color: Colors.black54)),
                    ],
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  const _NavLink({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}
