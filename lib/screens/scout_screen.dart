import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';
import 'package:jollof_wars/screens/vendor_profile_screen.dart';

class ScoutScreen extends StatefulWidget {
  const ScoutScreen({super.key});

  @override
  State<ScoutScreen> createState() => _ScoutScreenState();
}

class _ScoutScreenState extends State<ScoutScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Map Background (Simulated)
          Container(
            color: const Color(0xFF121418),
            child: CustomPaint(
              painter: MapGridPainter(),
            ),
          ),

          // Map Elements (Water/Parks simulated)
          Positioned(
            top: 100,
            right: 50,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2E25).withOpacity(0.6),
                shape: BoxShape.circle,
                boxShadow: const [BoxShadow(blurRadius: 50, color: Color(0xFF1A2E25))],
              ),
            ),
          ),

          // User Radar
          const Center(
            child: _RadarPulse(),
          ),

          // Pins
          const Positioned(
            top: 250,
            left: 80,
            child: _MapPin(
              name: "Mama Africa",
              imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuARem8uatflEm-COJipRLslRsKAFM1kzSwDfHY62KWmf9z7_pQ4ZnDHA-K_oy-yeUpjECQWwNvzDnQMjCHA-pQtELDsWdILf6DrkMfLUvXDYWse9tsTbX9gy1sPNLoI3Q0j54lekRjuJtEs1dPaI9Esbv7zCAnIZpubqjFjZYJl37lFdnwu2xraEgvOYcKIJTFtwNWkVEUll3APkFJyw2_T8jSRbAWNUJvZnig3BojA-gtcF9z8ojEajaxvPqyHp7w0NF-VmO01HJ2b",
            ),
          ),
          const Positioned(
            top: 350,
            right: 60,
            child: _MapPin(
              name: "#1 LAGOS LOUNGE",
              imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBYq12gfuMk1srElv89PO2UTQDI5ghsUfaV71ZkjaocKXbg7rtox6sV_cIap27g7u3cj5novB5GaJqM7ivffIZJZ-D6-UM49OxExqVzpABjowx3Nl_BLPDzfDMWCtRI1t0Xa8-k7LuScwr6VlBkotjC354KZ0rowHj3DgMjV5b8Jp06q3tyYPblYdtsJoikzsc4iQBTOUiM-on_0_GteaF-ADO4i0tWAGNvC0ohjFXOQpuAcuM6ZvCw4ozOorIUBgfLVIkIAKHIKlBR",
              isGold: true,
              isSelected: true,
            ),
          ),

          // Top Nav / Search
          Positioned(
            top: 60,
            left: 16,
            right: 16,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: JollofWarsTheme.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white24),
                          boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 10)],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: JollofWarsTheme.muted),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Search for Jollof nearby...",
                                style: theme.textTheme.bodyMedium?.copyWith(color: JollofWarsTheme.muted),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: JollofWarsTheme.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(Icons.tune, color: JollofWarsTheme.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(label: "OPEN NOW", isActive: true),
                      const SizedBox(width: 8),
                      _FilterChip(label: "NIGERIAN", isActive: false),
                      const SizedBox(width: 8),
                      _FilterChip(label: "GHANIAN", isActive: false),
                      const SizedBox(width: 8),
                      _FilterChip(label: "UNDER \$15", isActive: false),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Floating FAB
          Positioned(
            bottom: 260,
            right: 16,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: JollofWarsTheme.surface,
              shape: const CircleBorder(side: BorderSide(color: Colors.white24)),
              child: const Icon(Icons.my_location, color: JollofWarsTheme.primary),
            ),
          ),

          // Bottom Sheet (Intel Report)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 0), // Adjust for BottomNav if necessary
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: JollofWarsTheme.surface.withOpacity(0.95),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                border: const Border(top: BorderSide(color: Colors.white24)),
                boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 20)],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Thumbnail
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white24),
                          image: const DecorationImage(
                            image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuBYCdEcaNp_fh5c1Cfoj4eqShIRRkzw7KOn_YDTqPn5FmkXyB3IVRIxSl1Y65zaFY96R4dZt33M9YXGiwJZZvZcTkpNKsWbNmjjHMlX7Ur7r7LUzu0Hgjpp89gSo9VPmNW_nwZbOPZuTWd2qUlwkhXoN8tCoCqMwDPr9JEOnzPVLB07_h7ubRKPmXbW-tag7FsErm9DYA1CM58uwu807eQmuFTIhjVUVu1zogXTAuKANpaYf2RSI4SqLdotcoVqz1Xc3_FtsJNMpyI5"),
                            fit: BoxFit.cover,
                          ),
                        ),
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          color: JollofWarsTheme.destructive,
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          child: const Text("HOT", style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("NIGERIAN STYLE", style: theme.textTheme.labelSmall?.copyWith(color: JollofWarsTheme.primary, fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    const Icon(Icons.stars, size: 14, color: Color(0xFFFFD700)),
                                    const SizedBox(width: 4),
                                    Text("RANK #4", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text("LAGOS LOUNGE", style: theme.textTheme.displaySmall?.copyWith(fontSize: 28)),
                            const SizedBox(height: 4),
                            Text("Signature Smoky Jollof w/ Plantain", style: theme.textTheme.bodySmall?.copyWith(color: JollofWarsTheme.muted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("WAR RECORD", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text("12W", style: theme.textTheme.labelLarge?.copyWith(color: JollofWarsTheme.success)),
                              const SizedBox(width: 8),
                              Text("4L", style: theme.textTheme.labelLarge?.copyWith(color: JollofWarsTheme.destructive)),
                              const SizedBox(width: 8),
                              Text("0D", style: theme.textTheme.labelLarge),
                            ],
                          ),
                        ],
                      ),
                      Container(width: 1, height: 24, color: Colors.white24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("PRICE", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                          const SizedBox(height: 4),
                          Text("\$14.50", style: theme.textTheme.labelLarge),
                        ],
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                             Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const VendorProfileScreen()),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text("SCOUT PROFILE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: JollofWarsTheme.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.near_me, size: 18, color: Colors.black),
                              SizedBox(width: 8),
                              Text("NAVIGATE", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;

    // Draw Grid
    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 40) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RadarPulse extends StatefulWidget {
  const _RadarPulse();

  @override
  State<_RadarPulse> createState() => __RadarPulseState();
}

class __RadarPulseState extends State<_RadarPulse> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 100 * _controller.value + 50,
          height: 100 * _controller.value + 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: JollofWarsTheme.primary.withOpacity(1 - _controller.value), width: 2),
          ),
          child: Center(
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: JollofWarsTheme.primary,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [BoxShadow(color: JollofWarsTheme.primary, blurRadius: 10)],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MapPin extends StatelessWidget {
  final String name;
  final String imageUrl;
  final bool isGold;
  final bool isSelected;

  const _MapPin({required this.name, required this.imageUrl, this.isGold = false, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: isSelected ? 64 : 48,
          height: isSelected ? 64 : 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: isGold ? const Color(0xFFFFD700) : Colors.white24, width: 2),
            image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
            boxShadow: isGold ? [const BoxShadow(color: Color(0xFFFFD700), blurRadius: 20)] : null,
          ),
        ),
        if (isSelected && isGold)
           Transform.rotate(
            angle: 0.785,
            child: Container(
              width: 10, height: 10, color: const Color(0xFFFFD700),
            ),
           ),
        const SizedBox(height: 4),
        if (!isSelected)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.white24),
            ),
            child: Text(name, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _FilterChip({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? JollofWarsTheme.primary : JollofWarsTheme.surface.withOpacity(0.9),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: isActive ? JollofWarsTheme.primary : Colors.white24),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: isActive ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
