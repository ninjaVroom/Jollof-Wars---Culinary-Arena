import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';
import 'package:jollof_wars/screens/war_room_screen.dart';
import 'package:jollof_wars/screens/vendor_profile_screen.dart';
import 'package:jollof_wars/screens/record_screen.dart';

class ArenaScreen extends StatefulWidget {
  const ArenaScreen({super.key});

  @override
  State<ArenaScreen> createState() => _ArenaScreenState();
}

class _ArenaScreenState extends State<ArenaScreen> {
  final PageController _pageController = PageController();

  final List<Map<String, dynamic>> _arenaItems = [
    {
      'image': 'assets/images/unnamed_file_0', // Placeholder
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuD_IhrO9GMdfH6ksqzs-OwpDBWGROwUcSMcd_MwUNvza1UfWx19Rz9ABvNH2FvRD--MtlfoCh37sDy2Vb0HnCmafQVbujIMlGdScd21Dyg1Tx2tY8B7XEotVo46eB2RMsUGi8xKET7ZOHDPGC9Knj3N-qR5s-DrGALAqmWmk6XG-gUhjsxG_itbLeblbjw8ikLrCwK-EgBAptENPEYdWXKOA_Yhy4c1RS3nBEKxJwCg-7hxUIDJzuHbCePVSgvkyfH08AwHRMxeQd_x',
      'vendor': "Mama Aishat's Kitchen",
      'provenance': 'Lagos Style',
      'flag': '🇳🇬',
      'rating': 4.9,
      'desc': "The smokiest party jollof in the city. Beware of the goat meat, it bites back. 🔥",
      'isOpen': true,
      'vs': 'Red Pepper Bistro',
    },
    {
      'image': 'assets/images/unnamed_file_1', // Placeholder
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuATa3VGF6SF2UbAiqM3sKStEEdmw1El9fu4EdzrMAy2pyEd2EguihMBM7AU5mzRbep2OHz7gNK5C17WFmecFDBC2sNJq9I-qOYNL7odADuwX3I3cXf8HhrCsLVikBwWwSNakN_eFIwnSu5CWk0TrFiALh2GLN09DCkVRWQUTXHE6GYqJKGkCmgk36EWz6h4CrBPsbdityN4hLRNpaqmtEB9EXXAJUXQDv11wy7xOt2uvLG5CgiYyQnDI6FKZ_pQrZFfWLHBtMa0v3ju',
      'vendor': "Accra Heat Spot",
      'provenance': 'Ghana Style',
      'flag': '🇬🇭',
      'rating': 4.6,
      'desc': "Proper shito. Proper vibes. The basmati is cooked to perfection.",
      'isOpen': false,
      'vs': 'Kumasi Corner',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _arenaItems.length,
        itemBuilder: (context, index) {
          return ArenaCard(data: _arenaItems[index]);
        },
      ),
    );
  }
}

class ArenaCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const ArenaCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.network(
            data['imageUrl'],
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(color: JollofWarsTheme.backgroundDark);
            },
            errorBuilder: (context, error, stackTrace) {
               return Container(color: JollofWarsTheme.backgroundDark);
            },
          ),
        ),

        // Gradient Overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.transparent,
                  JollofWarsTheme.backgroundDark.withOpacity(0.95),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),

        // Top Status Bar (Versus Badge)
        Positioned(
          top: 60,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo
                Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: JollofWarsTheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      'JOLLOF WARS',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),

                // VS Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  transform: Matrix4.skewX(-0.2), // Skew effect
                  decoration: BoxDecoration(
                    color: JollofWarsTheme.destructive,
                    border: Border.all(color: Colors.white24),
                    boxShadow: [
                      BoxShadow(
                        color: JollofWarsTheme.destructive.withOpacity(0.6),
                        blurRadius: 15,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        'VS',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        data['vs'].toString().toUpperCase(),
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Right Side Actions
        Positioned(
          right: 16,
          bottom: 100,
          child: Column(
            children: [
              _ActionButton(
                icon: Icons.sports_mma,
                label: 'Fight',
                onTap: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WarRoomScreen()),
                  );
                },
              ),
              const SizedBox(height: 24),
              _ActionButton(
                icon: Icons.location_on,
                label: 'Scout',
                onTap: () {
                  // Navigate to scout? or just show tooltip
                },
              ),
              const SizedBox(height: 24),
              _ActionButton(
                icon: Icons.share,
                label: 'Share',
                onTap: () {},
              ),
              const SizedBox(height: 24),
              _ActionButton(
                icon: Icons.camera_alt,
                label: 'Review',
                onTap: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RecordScreen()),
                  );
                },
              ),
              const SizedBox(height: 24),
              // User Avatar
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: JollofWarsTheme.primary, width: 2),
                      image: const DecorationImage(
                        image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBibhCSum0WlCwB62yy9IW4r5Qn3vKfrWE_EEM2VuE9ZFW6Qd8SL7ZvKWLk3JjKxOpugIXhpbWBPziDYhs70Jc1lsbjlGKLRv4O2J5JHtd0t_hioY1r4QMj8FpwVNy_jJKMxijatKJ6hy7-KyVUYcrMCoeN7NqJwNVlHtZEadDthP4zfEg0fjvQCyJ6sBsgwLeEBSALfuVlVE6N3zJC5gKlYcPBAQdMyLae0UuPaHj8_wRp3ET5h-mMRbJj7nZN72ErP1pEHfBqpicC'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -4,
                    right: -4,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: JollofWarsTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('+', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Bottom Left HUD
        Positioned(
          left: 16,
          bottom: 100,
          right: 80, // Space for right actions
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Provenance Chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(data['flag'], style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 6),
                    Text(
                      data['provenance'].toString().toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: JollofWarsTheme.primary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Vendor Name
              GestureDetector(
                onTap: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const VendorProfileScreen()),
                  );
                },
                child: Text(
                  data['vendor'].toString().toUpperCase(),
                  style: theme.textTheme.displaySmall?.copyWith(
                    height: 0.9,
                    letterSpacing: -1,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Rating & Metadata
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: JollofWarsTheme.primary.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: JollofWarsTheme.primary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          data['rating'].toString(),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: JollofWarsTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '/5.0',
                          style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Open Status
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: data['isOpen'] ? JollofWarsTheme.success : JollofWarsTheme.muted,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        data['isOpen'] ? 'Open Now' : 'Closed',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: JollofWarsTheme.textMain.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                data['desc'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: JollofWarsTheme.textMain.withOpacity(0.9),
                  shadows: [
                    const Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: JollofWarsTheme.surface.withOpacity(0.4),
              border: Border.all(color: Colors.white10),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              shadows: [
                const Shadow(
                  offset: Offset(0, 1),
                  blurRadius: 2,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
