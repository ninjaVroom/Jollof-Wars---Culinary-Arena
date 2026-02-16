import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';

class WarRoomScreen extends StatefulWidget {
  const WarRoomScreen({super.key});

  @override
  State<WarRoomScreen> createState() => _WarRoomScreenState();
}

class _WarRoomScreenState extends State<WarRoomScreen> {
  String? _votedSide; // 'red' or 'blue'

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              // Red Corner (Top)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _votedSide = 'red'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCr6pe0icPqU3Ir_fiQDvXD5f9urjpGATZ53dOOZwSlQn-SQa0c0bgPXJFWXG_8wFZ-7zQVjS_pdcxekRYSDr2vx4bbTKFT8X5fqwWupToM2F0utiyAg-O8cGIHgROmqgoEVWY2FkXbWXttziGkiuMvvktoP9WmhvULCx6bwZcUq3GhfvloUsY6PxZ00cfyLqA5t4DOZ56Zgt76YIZ-wEZ1Ayio-vceME0oxEziZwW6B0wLwgjtRnZfcKoMMRCwgo7LepBuBxTrVvkw",
                        fit: BoxFit.cover,
                        color: _votedSide == 'blue' ? Colors.grey : null,
                        colorBlendMode: _votedSide == 'blue' ? BlendMode.saturation : null,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              JollofWarsTheme.destructive.withOpacity(0.6),
                              Colors.black.withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                      if (_votedSide == 'red')
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: JollofWarsTheme.primary, width: 4),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _CornerBadge(label: "RED CORNER", color: JollofWarsTheme.destructive),
                                _StyleBadge(flag: "🇳🇬", style: "LAGOS STYLE"),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("MAMA T'S\nKITCHEN", style: theme.textTheme.displayMedium),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.local_fire_department, color: JollofWarsTheme.primary, size: 16),
                                    const SizedBox(width: 4),
                                    Text("SPICE LEVEL: MAGMA", style: theme.textTheme.labelSmall),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (_votedSide != null)
                        Positioned(
                          right: 24,
                          bottom: 60,
                          child: Text("65%", style: theme.textTheme.displayLarge?.copyWith(color: JollofWarsTheme.primary)),
                        ),
                    ],
                  ),
                ),
              ),

              // Blue Corner (Bottom)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _votedSide = 'blue'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuChoIqf6E_mGn-3_0xP_m-UoeK6b9eg_bTZe2nm-Lo-F_Z3BWMsVFj6AioOgvjBZMuvFEJXuwhmoaIip7tBw5s0yqmnvJZfod6LkyxvF226714YcRgMklJkXUIjkTJPCvbq5dLMmFj6AioOgvjBZMuvFEJXuwhmoaIip7tBw5s0yqmnvJZfod6LkyxvF226714YcRgMklJkXUIjkTJPCvbq5dLMmFjwwk6wcPqhJyqNUkD4UiNDOXn0Nks4sD1X5ClYX500DQcKFHjALpwdG7f5xJ7WI60IdAdnQG_1kAd8a9aUhga4tonrSXmvgWU9lKddnY8SqkFcJKlGg5LKEB6-h-zq776RtSge",
                        fit: BoxFit.cover,
                        color: _votedSide == 'red' ? Colors.grey : null,
                        colorBlendMode: _votedSide == 'red' ? BlendMode.saturation : null,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              JollofWarsTheme.challengerBlue.withOpacity(0.6),
                              Colors.black.withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                      if (_votedSide == 'blue')
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: JollofWarsTheme.primary, width: 4),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(height: 40), // Space for divider
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "GOLD COAST\nBITES",
                                  style: theme.textTheme.displayMedium,
                                  textAlign: TextAlign.right,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("SPICE LEVEL: HOT", style: theme.textTheme.labelSmall),
                                    const SizedBox(width: 4),
                                    const Icon(Icons.local_fire_department, color: JollofWarsTheme.primary, size: 16),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _StyleBadge(flag: "🇬🇭", style: "ACCRA STYLE"),
                                _CornerBadge(label: "BLUE CORNER", color: JollofWarsTheme.challengerBlue),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (_votedSide != null)
                        Positioned(
                          right: 24,
                          top: 60,
                          child: Text("35%", style: theme.textTheme.displayLarge?.copyWith(color: JollofWarsTheme.muted)),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Divider (Center)
          Center(
            child: Transform.rotate(
              angle: -0.1, // Skew effect
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: JollofWarsTheme.backgroundDark,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 20)],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("VS", style: theme.textTheme.displaySmall?.copyWith(fontStyle: FontStyle.italic)),
                    const SizedBox(width: 8),
                    const Icon(Icons.bolt, color: JollofWarsTheme.primary, size: 32),
                  ],
                ),
              ),
            ),
          ),

          // Close Button
          Positioned(
            top: 40,
            right: 16,
            child: CircleAvatar(
              backgroundColor: Colors.black54,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CornerBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _CornerBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
    );
  }
}

class _StyleBadge extends StatelessWidget {
  final String flag;
  final String style;

  const _StyleBadge({required this.flag, required this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Text(flag),
          const SizedBox(width: 4),
          Text(style, style: const TextStyle(color: JollofWarsTheme.muted, fontWeight: FontWeight.bold, fontSize: 10)),
        ],
      ),
    );
  }
}
