import 'dart:ui';
import 'package:flutter/material.dart';

enum BlurType { currency, countryList, card, priceList }

class BlurLoadingCard extends StatefulWidget {
  const BlurLoadingCard({
    super.key,
    this.height,
    this.borderRadius = 22,
    this.isFullScreen = false,
    this.type = BlurType.card,
  });

  final double? height;
  final double borderRadius;
  final bool isFullScreen;
  final BlurType type;

  @override
  State<BlurLoadingCard> createState() => _BlurLoadingCardState();
}

class _BlurLoadingCardState extends State<BlurLoadingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    
    _pulse = Tween<double>(begin: 0.12, end: 0.35).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        return ClipRRect(
          borderRadius: widget.isFullScreen ? BorderRadius.zero : BorderRadius.circular(widget.borderRadius),
          child: Stack(
            children: [

              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  height: widget.isFullScreen ? double.infinity : widget.height ?? 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.08), 
                    borderRadius: widget.isFullScreen ? BorderRadius.zero : BorderRadius.circular(widget.borderRadius),
                  ),
                ),
              ),


              Container(
                height: widget.isFullScreen ? double.infinity : widget.height ?? 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: _pulse.value),
                ),
              ),


              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: _buildSkeletonLayout(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSkeletonLayout() {
    switch (widget.type) {
      case BlurType.currency:
        return _currencySkeleton();
      case BlurType.countryList:
        return _countryListSkeleton();
      case BlurType.priceList:
        return _priceListSkeleton();
      case BlurType.card:
      default:
        return _defaultCardSkeleton();
    }
  }

  Widget _currencySkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _skeleton(width: double.infinity, height: 70, radius: 16, opacity: _pulse.value + 0.2),
        const SizedBox(height: 24),
        _skeleton(width: 180, height: 22, opacity: _pulse.value + 0.15),
        const SizedBox(height: 16),
        _skeleton(width: double.infinity, height: 220, radius: 28, opacity: _pulse.value + 0.25),
        const SizedBox(height: 32),
        _skeleton(width: 150, height: 22, opacity: _pulse.value + 0.15),
        const SizedBox(height: 16),
        _skeleton(width: double.infinity, height: 160, radius: 24, opacity: _pulse.value + 0.2),
      ],
    );
  }

  Widget _countryListSkeleton() {
    return Column(
      children: [
        Center(child: _skeleton(width: 40, height: 4, radius: 10, opacity: _pulse.value + 0.1)),
        const SizedBox(height: 16),
        _skeleton(width: double.infinity, height: 50, radius: 12, opacity: _pulse.value + 0.2),
        const SizedBox(height: 12),
        Align(alignment: Alignment.centerLeft, child: _skeleton(width: 100, height: 12, opacity: _pulse.value + 0.1)),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  _skeleton(width: 32, height: 32, radius: 6, opacity: _pulse.value + 0.2),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _skeleton(width: 140, height: 14, opacity: _pulse.value + 0.15),
                      const SizedBox(height: 6),
                      _skeleton(width: 60, height: 10, opacity: _pulse.value + 0.1),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _priceListSkeleton() {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: _skeleton(width: double.infinity, height: 140, radius: 22, opacity: _pulse.value + 0.2),
      ),
    );
  }

  Widget _defaultCardSkeleton() {
    return Column(
      mainAxisAlignment: widget.isFullScreen ? MainAxisAlignment.center : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _skeleton(width: 160, opacity: _pulse.value + 0.25),
        const SizedBox(height: 20),
        _skeleton(width: double.infinity, height: 35, opacity: _pulse.value + 0.15),
        const SizedBox(height: 12),
        _skeleton(width: double.infinity, height: 35, opacity: _pulse.value + 0.15),
        const SizedBox(height: 40),
        _skeleton(width: 120, opacity: _pulse.value + 0.2),
      ],
    );
  }

  Widget _skeleton({
    required double width,
    double height = 14,
    double radius = 10,
    required double opacity,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: opacity.clamp(0.0, 1.0)),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
