import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  bool _showScorecard = true; // Show by default as per design reference
  double _rating = 8.9;
  String _winner = 'Lagos Style';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Simulated Camera Feed
          Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuARpYD1zFUruf0ZHApXaDGX23OVFw5GU1neMph3eskjbHXUFu85t8rTfgWgK4VVKJ-Y36DH2hHjCe64rdc6olChhgaNDvpzcrnqQpTJ2POtcXRKPZcO3OCxc8-ledHJdvPAjG8sr_QoQ1m0OKUFv87h5dNKu2j5LoYr1Osnuv-EnHhfvrb9JlDvT26t917jU3p_k7YemF-cB-hsSbqhr7a7lKxbjVHY9DO8mvU0e7-aJY_9_R6zCYRfFrbw5m79p00-u5VeSaon1Pwu',
            fit: BoxFit.cover,
            color: Colors.white.withOpacity(0.8),
            colorBlendMode: BlendMode.modulate,
          ),

          // AR Overlay: Fight Night Watermark
          Positioned(
            top: 120,
            right: 24,
            child: Transform.rotate(
              angle: -1.5708, // -90 deg
              alignment: Alignment.bottomRight,
              child: Opacity(
                opacity: 0.4,
                child: Text(
                  "FIGHT\nNIGHT",
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 80,
                    height: 0.9,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ),
          ),

          // HUD: Header
          Positioned(
            top: 48,
            left: 24,
            right: 24,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Close Button
                _CircleButton(
                  icon: Icons.close,
                  onTap: () => Navigator.pop(context),
                ),

                // Fighter Tag
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: JollofWarsTheme.primary.withOpacity(0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: JollofWarsTheme.primary.withOpacity(0.3),
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.restaurant, color: JollofWarsTheme.primary, size: 16),
                          const SizedBox(width: 8),
                          Text(
                            "MAMA PUT LAGOS",
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: JollofWarsTheme.primary,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.expand_more, color: Colors.white54, size: 16),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: JollofWarsTheme.destructive,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "REC 00:04",
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: JollofWarsTheme.destructive,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Flash/Flip
                const Column(
                  children: [
                    _CircleButton(icon: Icons.cameraswitch),
                    SizedBox(height: 16),
                    _CircleButton(icon: Icons.flash_on),
                  ],
                ),
              ],
            ),
          ),

          // Right Side: Spicometer
          Positioned(
            right: 24,
            top: MediaQuery.of(context).size.height * 0.3,
            child: Column(
              children: [
                const Icon(Icons.local_fire_department, color: JollofWarsTheme.destructive, size: 32),
                const SizedBox(height: 8),
                Container(
                  height: 180,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      // Gradient Track
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              JollofWarsTheme.primary,
                              JollofWarsTheme.destructive,
                            ],
                          ),
                        ),
                      ),
                      // Mask (Top 20% empty)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: 36, // 20%
                        child: Container(
                          decoration: const BoxDecoration(
                            color: JollofWarsTheme.surface,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                            border: Border(bottom: BorderSide(color: Colors.white24, width: 2)),
                          ),
                        ),
                      ),
                      // Ticks
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(5, (index) =>
                          Container(height: 1, width: 20, color: Colors.black26),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    "SPICOMETER",
                    style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 2),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Controls (Visible when not showing scorecard)
          if (!_showScorecard)
            Positioned(
              bottom: 48,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const _CircleButton(icon: Icons.auto_fix_high, size: 48, label: "FX"),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showScorecard = true;
                      });
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: JollofWarsTheme.primary, width: 4),
                      ),
                      child: Center(
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: JollofWarsTheme.destructive,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: JollofWarsTheme.destructive.withOpacity(0.5),
                                blurRadius: 15,
                              )
                            ],
                          ),
                          child: const Icon(Icons.stop, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                   const _CircleButton(icon: Icons.image, size: 48, label: "Upload"),
                ],
              ),
            ),

          // Post-Record Overlay (Bottom Sheet)
          if (_showScorecard)
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: JollofWarsTheme.surface.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white12),
                  boxShadow: const [
                    BoxShadow(color: Colors.black45, blurRadius: 20, spreadRadius: 5),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("SCORECARD", style: theme.textTheme.displaySmall),
                        Row(
                          children: [
                            const Icon(Icons.emoji_events, color: JollofWarsTheme.primary, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              "WAR ROOM",
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: JollofWarsTheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Declare Winner Toggle
                    Text("DECLARE WINNER", style: theme.textTheme.labelSmall),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: JollofWarsTheme.backgroundDark,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: _WinnerToggleBtn(
                            label: "LAGOS STYLE",
                            isSelected: _winner == 'Lagos Style',
                            onTap: () => setState(() => _winner = 'Lagos Style'),
                          )),
                          Expanded(child: _WinnerToggleBtn(
                            label: "ACCRA STYLE",
                            isSelected: _winner == 'Accra Style',
                            onTap: () => setState(() => _winner = 'Accra Style'),
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Rating Slider
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("TASTE RATING", style: theme.textTheme.labelSmall),
                        Text(_rating.toString(), style: theme.textTheme.displayMedium?.copyWith(color: JollofWarsTheme.primary)),
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: JollofWarsTheme.primary,
                        inactiveTrackColor: JollofWarsTheme.backgroundDark,
                        thumbColor: JollofWarsTheme.primary,
                        overlayColor: JollofWarsTheme.primary.withOpacity(0.2),
                        trackHeight: 8,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                      ),
                      child: Slider(
                        value: _rating,
                        min: 1.0,
                        max: 10.0,
                        onChanged: (val) => setState(() => _rating = double.parse(val.toStringAsFixed(1))),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("WEAK", style: theme.textTheme.labelSmall),
                          Text("MID", style: theme.textTheme.labelSmall),
                          Text("KO", style: theme.textTheme.labelSmall),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Comment Input
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Add your commentary...",
                        hintStyle: TextStyle(color: JollofWarsTheme.muted.withOpacity(0.5)),
                        prefixIcon: const Icon(Icons.edit, color: JollofWarsTheme.muted),
                        filled: true,
                        fillColor: JollofWarsTheme.backgroundDark,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white12),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Publish Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          // Submit action
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: JollofWarsTheme.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "PUBLISH REVIEW",
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.send, color: Colors.black),
                          ],
                        ),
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
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final String? label;

  const _CircleButton({required this.icon, this.onTap, this.size = 40, this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white12),
            ),
            child: Icon(icon, color: Colors.white, size: size * 0.5),
          ),
          if (label != null) ...[
            const SizedBox(height: 4),
            Text(label!, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10)),
          ]
        ],
      ),
    );
  }
}

class _WinnerToggleBtn extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _WinnerToggleBtn({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? JollofWarsTheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: isSelected ? JollofWarsTheme.backgroundDark : JollofWarsTheme.muted,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
