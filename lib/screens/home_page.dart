import 'dart:async';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.slate50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _AppHeader()),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Find restorative care\nnear you.',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.slate900,
                  height: 1.2,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _SearchBar()),
            const SizedBox(height: 24),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _Categories()),
            const SizedBox(height: 32),
            const _PromoCarousel(),
            const SizedBox(height: 32),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _SectionHeader()),
            const SizedBox(height: 16),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _ClinicList()),
          ],
        ),
      ),
    );
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Aura Health',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.slate500,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryDefault,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Central Park, New York',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.slate900,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: AppTheme.slate400),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.slate200),
          ),
          child: const FaIcon(FontAwesomeIcons.bell, size: 18, color: AppTheme.slate900),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.slate900.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        children: [
          FaIcon(FontAwesomeIcons.magnifyingGlass, color: AppTheme.slate400, size: 18),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search for clinic names or specialists',
              style: TextStyle(color: AppTheme.slate400, fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories();

  @override
  Widget build(BuildContext context) {
    final categories = ['All Clinics', 'Pediatrics', 'Dental', 'Vision'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.asMap().entries.map((entry) {
          final isSelected = entry.key == 0;
          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.slate900 : Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: isSelected ? null : Border.all(color: AppTheme.slate200),
            ),
            child: Text(
              entry.value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : AppTheme.slate500,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _PromoCarousel extends StatefulWidget {
  const _PromoCarousel();

  @override
  State<_PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<_PromoCarousel> {
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  final List<Map<String, dynamic>> _promos = [
    {
      'title': 'Free Health\nScreenings',
      'subtitle': 'Available for all residents this\nweekend at Aura Centers.',
      'imageUrl':
          'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&auto=format&fit=crop&q=60',
    },
    {
      'title': '20% Off Dental\nCheckups',
      'subtitle': 'Book your next dental appointment\nbefore the end of the month.',
      'imageUrl':
          'https://images.unsplash.com/photo-1593054999502-d9bdeb0298c2?w=800&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Pediatric Care\nWorkshops',
      'subtitle': 'Join our experts for a workshop on\nchild nutrition and safety.',
      'imageUrl':
          'https://images.unsplash.com/photo-1502086223501-7ea6ecd79368?w=800&auto=format&fit=crop&q=60',
    },
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentPage < _promos.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _promos.length,
            itemBuilder: (context, index) {
              final promo = _promos[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  // Background Image
                  Image.network(promo['imageUrl'] as String, fit: BoxFit.cover),
                  // Gradient Overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.black.withValues(alpha: 0.2),
                        ],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      ),
                    ),
                  ),
                  // Text Content
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryDefault.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'PROMOTION',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            promo['title'] as String,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            promo['subtitle'] as String,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 24),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              final promoTitle = (promo['title'] as String).replaceAll('\n', ' ');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Learn more about $promoTitle')),
                              );
                            },
                            child: const Text(
                              'Learn More \u2192',
                              style: TextStyle(
                                color: Colors.white,
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_promos.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 6),
              height: 6,
              width: _currentPage == index ? 24 : 6,
              decoration: BoxDecoration(
                color: _currentPage == index ? AppTheme.primaryDefault : AppTheme.slate200,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nearby Clinics',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppTheme.slate900),
            ),
            const SizedBox(height: 4),
            const Text(
              'Top rated facilities within 5km of you',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.slate500),
            ),
          ],
        ),
        const Text(
          'See All',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryDefault,
          ),
        ),
      ],
    );
  }
}

class _ClinicList extends StatelessWidget {
  const _ClinicList();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _ClinicCard(
          name: 'Lumina Wellness',
          specialty: 'Family Practice • Pediatrics',
          status: 'Open Now • Closes 8:00 PM',
          isOpen: true,
          distance: '2.5KM',
          availability: 'AVAILABLE TODAY',
          nextTime: 'Next: 2:30 PM',
          rating: '4.8',
          imageUrls: [
            'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1504439468489-c8920d796a29?w=800&auto=format&fit=crop&q=60',
          ],
          imageAutoScrollDelay: Duration.zero,
        ),
        SizedBox(height: 16),
        _ClinicCard(
          name: 'Serene Dental',
          specialty: 'Orthodontics • Aesthetic',
          status: 'Open Now • Closes 6:00 PM',
          isOpen: true,
          distance: '3.1KM',
          availability: 'AVAILABLE TODAY',
          nextTime: 'Next: 4:15 PM',
          rating: '4.7',
          imageUrls: [
            'https://images.unsplash.com/photo-1629909613654-28e377c37b09?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1606811971618-4486d14f3f99?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1609840114035-3c981b782dfe?w=800&auto=format&fit=crop&q=60',
          ],
          imageAutoScrollDelay: Duration(milliseconds: 1200),
        ),
        SizedBox(height: 16),
        _ClinicCard(
          name: 'City Heart Expert',
          specialty: 'Cardiology • Internal Med',
          status: 'Closed • Opens Tomorrow 9 AM',
          isOpen: false,
          distance: '4.8KM',
          availability: 'TOMORROW',
          nextTime: 'First: 9:00 AM',
          rating: '4.9',
          imageUrls: [
            'https://images.unsplash.com/photo-1516549655169-df83a0774514?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1538108149393-fbbd81895907?w=800&auto=format&fit=crop&q=60',
            'https://images.unsplash.com/photo-1551076805-e1869033e561?w=800&auto=format&fit=crop&q=60',
          ],
          imageAutoScrollDelay: Duration(milliseconds: 2400),
        ),
      ],
    );
  }
}

class _ClinicImageCarousel extends StatefulWidget {
  const _ClinicImageCarousel({required this.imageUrls, required this.autoScrollDelay});

  final List<String> imageUrls;
  final Duration autoScrollDelay;

  @override
  State<_ClinicImageCarousel> createState() => _ClinicImageCarouselState();
}

class _ClinicImageCarouselState extends State<_ClinicImageCarousel> {
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    if (widget.imageUrls.length < 2) {
      return;
    }

    _timer = Timer(widget.autoScrollDelay, () {
      if (!mounted) {
        return;
      }

      _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
        _showNextImage();
      });
    });
  }

  void _showNextImage() {
    if (!mounted || !_pageController.hasClients) {
      return;
    }

    _currentPage = (_currentPage + 1) % widget.imageUrls.length;
    _pageController.animateToPage(
      _currentPage,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SizedBox(
        height: 150,
        width: double.infinity,
        child: PageView.builder(
          controller: _pageController,
          onPageChanged: (index) => _currentPage = index,
          itemCount: widget.imageUrls.length,
          itemBuilder: (context, index) {
            return Image.network(
              widget.imageUrls[index],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppTheme.slate100,
                child: const Center(child: Icon(Icons.image_outlined, color: AppTheme.slate400)),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ClinicCard extends StatelessWidget {
  const _ClinicCard({
    required this.name,
    required this.specialty,
    required this.status,
    required this.isOpen,
    required this.distance,
    required this.availability,
    required this.nextTime,
    required this.rating,
    required this.imageUrls,
    required this.imageAutoScrollDelay,
  });

  final String name;
  final String specialty;
  final String status;
  final bool isOpen;
  final String distance;
  final String availability;
  final String nextTime;
  final String rating;
  final List<String> imageUrls;
  final Duration imageAutoScrollDelay;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.slate200),
        boxShadow: [
          BoxShadow(
            color: AppTheme.slate900.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              _ClinicImageCarousel(imageUrls: imageUrls, autoScrollDelay: imageAutoScrollDelay),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 16),
                      const SizedBox(width: 4),
                      Text(
                        rating,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.slate900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.slate900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  specialty,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.slate500,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isOpen ? const Color(0xFF10B981) : AppTheme.slate400,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.slate500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: AppTheme.slate200),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on_rounded, color: AppTheme.slate400, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          distance,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.slate500,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isOpen ? AppTheme.primary50 : AppTheme.slate100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            availability,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: isOpen ? AppTheme.primary700 : AppTheme.slate500,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          nextTime,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isOpen ? AppTheme.primaryDefault : AppTheme.slate500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
