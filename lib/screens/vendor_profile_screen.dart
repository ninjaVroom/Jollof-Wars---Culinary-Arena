import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';
import 'package:jollof_wars/screens/order_screen.dart';

class VendorProfileScreen extends StatelessWidget {
  const VendorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBLOa9nfQk-9BaOxC7sM-0o_9KBuMclF4YW5ktTcxecjccykFz1T2oMAfKN5O_MoBFFvVtyE613HUgmhubOe7sBKu5_BNSxCPwYuQZKIOeHoOPO_jz9M8TZg-3NixhpS9xgviaTSY8ZM-fh1gwXERbYlE86XbgfPERXYegyAhMVRoiZW7GwQ00JEe_SH1cjnGk2Po2KvTZwJtu7KwVlpa0hBI2lpDro_aLJMPrd-iu0gfCdzRM0G27m-X_mEMbnarxczSsxJ572yMpq',
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          JollofWarsTheme.backgroundDark.withOpacity(0.8),
                          JollofWarsTheme.backgroundDark,
                        ],
                        stops: const [0.5, 0.8, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: JollofWarsTheme.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'LAGOS STYLE',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.star, color: JollofWarsTheme.primary, size: 14),
                            Text('4.9', style: theme.textTheme.labelMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text(' (520+ Wars)', style: theme.textTheme.labelSmall),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "LAGOS ISLAND\nKITCHEN",
                          style: theme.textTheme.displayMedium?.copyWith(height: 0.9),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 14, color: JollofWarsTheme.muted),
                            const SizedBox(width: 4),
                            Text(
                              "128 Rye Lane, Peckham • Open until 2AM",
                              style: theme.textTheme.bodyMedium?.copyWith(color: JollofWarsTheme.muted),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tale of the Tape
                  Row(
                    children: [
                      Container(width: 8, height: 8, decoration: const BoxDecoration(color: JollofWarsTheme.primary, shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Text("TALE OF THE TAPE", style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 1.5)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _StatBox(label: "Wins", value: "124", sub: "▲ 12%", subColor: JollofWarsTheme.success)),
                      const SizedBox(width: 8),
                      Expanded(child: _StatBox(label: "Spice Level", value: "🌶️🌶️🌶️", sub: "MAGMA", subColor: JollofWarsTheme.muted)),
                      const SizedBox(width: 8),
                      Expanded(child: _StatBox(label: "Rank", value: "#4", sub: "LDN CIRCUIT", subColor: JollofWarsTheme.muted)),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Review Tape
                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _ReviewCard(name: "@JollofQueen", text: "Absolute knockout flavor.", avatarColor: Colors.purple),
                        SizedBox(width: 12),
                        _ReviewCard(name: "@SpicyBoi99", text: "Sweating but can't stop.", avatarColor: Colors.blue),
                        SizedBox(width: 12),
                        _ReviewCard(name: "@FoodFighter", text: "Best in Peckham. Period.", avatarColor: Colors.green),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Menu Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("FIGHTER LOADOUT", style: theme.textTheme.headlineMedium?.copyWith(fontStyle: FontStyle.italic)),
                      Row(
                        children: [
                          _FilterChip(label: "Main", isSelected: true),
                          const SizedBox(width: 8),
                          _FilterChip(label: "Sides", isSelected: false),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Menu Items
                  _MenuItem(
                    title: "Heavyweight Combo",
                    desc: "Smoky Party Jollof, 1/4 Spicy Chicken, 3pcs Plantain, & Coleslaw.",
                    price: "\$15.00",
                    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDM-OV_TNGE-K-hiid2413fb1r3j8a62yO4okUFLzJHdT6J4EdCrBL1Brzk5o_DbZYJ5fTHyhcNR2R2PVljYv_PVp5gmLWUfKcP7B00vXJt7hjlezCuxWnQJbGaz_7WUUSUFvB06XrcL3b3KZEfKippwmzkVvPMgyYSlSwbljXLP2jM2-V_kmTGKMROvwLaGKw1GbTXCuKG6LyytQZr0taY-Rk9WiFzMyU9k2LfOTgVTudCQ_abi71Haa-JBWT_gjww_QDQRY6mhmEe",
                    isHighlight: true,
                  ),
                  const SizedBox(height: 16),
                  _MenuItem(
                    title: "Fried Rice Special",
                    desc: "Nigerian style fried rice with grilled prawns and turkey wings.",
                    price: "\$16.50",
                    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuD9XaYdhLnz8nhsrlARptZ-TdZTWO3UtOU84Pv96dh8NDJ6fNcpjaqanVieUaAlooZyXsRc6P1tNEyNaT3krBqGb2wFghCTelGHJsvs43SU0uIbscbVvgk5WdWAOZexx-5hiaUSV_JIKnHZqjx8DA1yUy_M0dJrs36M-2ZTW2S8K4j04Q7dx0f5Su3sQ6ASeWK7nwsaW3TRwJ538hkqbkNgjqwizarbfDQywBrOYg0gvrWn-eo6Im4PWlTT-HVBNEH_immBTc592yzo",
                  ),
                  const SizedBox(height: 16),
                  _MenuItem(
                    title: "Knockout Suya",
                    desc: "Extra spicy beef skewers with yaji spice and red onions.",
                    price: "\$12.00",
                    imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCHSngHJLQUlLp40E0e3Ng9BaCUyv6UpWa1JZSS3NKH9-9t0I4iB2FmPm3GVd0gK_GijuktrGf3fvUGQ75X7uU6smCV0U6qNGciuTL75qWcVDOZu9kWWs4tqe7o8YdJZNTNtYmngogvrWWsGwbDJb8PE_Wh55Blf0-f9eATBtVIr0reZRyY-9ob1KxtJy8UFMkaaslTMMHxXzf8YQeV8rawFP2x056rmxKbjl0wlQ1wRm0cHqeH-csKNc00I7MRBjxm2geidXUI-iJY",
                  ),
                   const SizedBox(height: 80), // Space for FAB
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: FloatingActionButton.extended(
            onPressed: () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrderScreen()),
              );
            },
            backgroundColor: JollofWarsTheme.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            label: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "SECURE THE BAG",
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(4)),
                  child: const Text("\$15.00", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.black),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final Color subColor;

  const _StatBox({required this.label, required this.value, required this.sub, required this.subColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: JollofWarsTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Text(label.toUpperCase(), style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
          const SizedBox(height: 4),
          Text(value, style: theme.textTheme.headlineLarge),
          const SizedBox(height: 4),
          Text(sub, style: theme.textTheme.labelSmall?.copyWith(color: subColor, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String text;
  final Color avatarColor;

  const _ReviewCard({required this.name, required this.text, required this.avatarColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 280,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: JollofWarsTheme.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: avatarColor, radius: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(name, style: theme.textTheme.labelSmall?.copyWith(color: JollofWarsTheme.primary, fontWeight: FontWeight.bold)),
              Text(text, style: theme.textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        border: Border.all(color: isSelected ? Colors.white : Colors.white24),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: isSelected ? Colors.black : JollofWarsTheme.muted,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String title;
  final String desc;
  final String price;
  final String imageUrl;
  final bool isHighlight;

  const _MenuItem({
    required this.title,
    required this.desc,
    required this.price,
    required this.imageUrl,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: JollofWarsTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: isHighlight ? Border.all(color: JollofWarsTheme.primary.withOpacity(0.5), width: 2) : Border.all(color: Colors.white12),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title.toUpperCase(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(desc, style: theme.textTheme.bodySmall?.copyWith(color: JollofWarsTheme.muted), maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(price, style: theme.textTheme.headlineSmall?.copyWith(color: isHighlight ? JollofWarsTheme.primary : Colors.white)),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: isHighlight ? JollofWarsTheme.primary : Colors.white24,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(Icons.add, size: 20, color: isHighlight ? Colors.black : Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isHighlight)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const BoxDecoration(
                  color: JollofWarsTheme.primary,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(8), topRight: Radius.circular(6)),
                ),
                child: Text("CHAMPION'S CHOICE", style: theme.textTheme.labelSmall?.copyWith(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 8)),
              ),
            ),
        ],
      ),
    );
  }
}
