import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'responsive.dart';
import 'product.dart';
import 'theme.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  String selectedCategory = 'All';

  List<String> get categories => [
        'All',
        ...{for (var p in placeholderProducts) p.category},
      ];

  List<Product> get filteredProducts => selectedCategory == 'All'
      ? placeholderProducts
      : placeholderProducts
            .where((p) => p.category == selectedCategory)
            .toList();

  Future<void> _handleProductTap(Product product) async {
    // TODO: fire pixel "click"/"lead" event here later (FB / TikTok / Meta)
    final uri = Uri.parse(product.temuLink);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Facebook Pixel / TikTok Pixel / Meta Pixel PageView event fires here later

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            const SizedBox(height: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildProductGrid(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightCard,
        border: const Border(
          bottom: BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(6),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Back button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.glassBg,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Title
              Expanded(
                child: ShaderMask(
                  shaderCallback: (bounds) =>
                      AppGradients.buttonGradient.createShader(bounds),
                  child: Text(
                    '🛍️ Shop',
                    style: AppTextStyles.heading2.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

            ],
          ),
          const SizedBox(height: 16),

          // Category pills
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categories.map((c) {
                final isSelected = selectedCategory == c;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: _CategoryPill(
                    label: c,
                    isSelected: isSelected,
                    onTap: () => setState(() => selectedCategory = c),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / 240).floor().clamp(2, 5);
        return GridView.builder(
          padding: const EdgeInsets.only(top: 16, bottom: 32),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.72,
          ),
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
            return _ProductCard(
              product: product,
              onTap: () => _handleProductTap(product),
            );
          },
        );
      },
    );
  }
}

// ─── Category Pill ──────────────────────────────────────────────────────────

class _CategoryPill extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_CategoryPill> createState() => _CategoryPillState();
}

class _CategoryPillState extends State<_CategoryPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: widget.isSelected ? AppGradients.buttonGradient : null,
            color: widget.isSelected
                ? null
                : (_hovered ? AppColors.hotPink.withAlpha(8) : Colors.transparent),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: widget.isSelected
                  ? Colors.transparent
                  : (_hovered ? AppColors.hotPink.withAlpha(60) : AppColors.glassBorder),
            ),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: AppColors.hotPink.withAlpha(30),
                      blurRadius: 12,
                      spreadRadius: 0,
                    ),
                  ]
                : [],
          ),
          child: Text(
            widget.label,
            style: AppTextStyles.caption.copyWith(
              color: widget.isSelected
                  ? Colors.white
                  : (_hovered ? AppColors.hotPink : AppColors.textSecondary),
              fontWeight:
                  widget.isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Product Card ───────────────────────────────────────────────────────────

class _ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback onTap;

  const _ProductCard({required this.product, required this.onTap});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          transform: _hovered
              ? (Matrix4.identity()..scaleByDouble(1.03, 1.03, 1.0, 1.0))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.lightCard,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: _hovered
                  ? AppColors.hotPink.withAlpha(80)
                  : AppColors.glassBorder,
              width: _hovered ? 1.5 : 1,
            ),
            boxShadow: _hovered
                ? AppShadows.cardShadowHover
                : AppShadows.cardShadow,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Image
              Expanded(
                flex: 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Placeholder background while image loads
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.glassBg,
                            AppColors.electricPurple.withAlpha(8),
                            AppColors.glassBg,
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 32,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                    // Product image from local assets
                    Image.asset(
                      widget.product.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.lightBg,
                          child: Center(
                            child: Text(
                              widget.product.emoji,
                              style: const TextStyle(fontSize: 48),
                            ),
                          ),
                        );
                      },
                    ),

                    // Emoji badge
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.lightCard.withAlpha(220),
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Text(
                          widget.product.emoji,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Info section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyBold.copyWith(fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      // Category tag
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.electricPurple.withAlpha(12),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          widget.product.category,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.electricPurple,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // View deal CTA
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient:
                              _hovered ? AppGradients.buttonGradient : null,
                          color: _hovered ? null : AppColors.glassBg,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: _hovered
                              ? null
                              : Border.all(color: AppColors.glassBorder),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View Deal',
                              style: AppTextStyles.caption.copyWith(
                                color: _hovered
                                    ? Colors.white
                                    : AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: _hovered
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            ),
                          ],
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
    );
  }
}
