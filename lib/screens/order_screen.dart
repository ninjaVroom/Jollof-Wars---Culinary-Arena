import 'package:flutter/material.dart';
import 'package:jollof_wars/theme.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String _selectedProtein = 'beef';
  double _heatLevel = 3.0;
  final List<String> _selectedAddons = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent, // For modal feel if used as dialog
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Context (Blurred)
          Image.network(
            "https://images.unsplash.com/photo-1543353071-87d367c91d63?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.8),
            colorBlendMode: BlendMode.darken,
          ),

          // Sheet Container
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: const BoxDecoration(
                color: JollofWarsTheme.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 40)],
              ),
              child: Column(
                children: [
                  // Handle
                  Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      width: 48,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),

                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuBg-Dbm4S25RRhfDk8EQRerzZZUZKRef-2eRlm21OnyijpvkHhFuAkXkUU68J3sV0YB4iXXQJ7jSHZJPI8avKyiAzAwho_Mp60wuxYpbVwJdh70pjNexVxWdq0FIIXxssQj0VBMEbt7HwEkw6GnubOjNe0Ku76SqkLO2wNJ6p6qLQW9fxzjfREQcXpm8SwBazH6YtT7UeSUr55y5zw_bOl343gRV9mRsb5fxWeO0eApM37IsXvjMJsp_d6Z_JbLfa9vN7BaddzJIzCq"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("JOLLOF COMBO", style: theme.textTheme.headlineLarge?.copyWith(fontSize: 28, height: 1)),
                              const SizedBox(height: 4),
                              Text("W/ Plantain & Coleslaw", style: theme.textTheme.labelSmall?.copyWith(color: JollofWarsTheme.primary, letterSpacing: 1)),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Base Price", style: theme.textTheme.bodyMedium?.copyWith(color: JollofWarsTheme.muted)),
                                  Text("\$15.00", style: theme.textTheme.titleLarge),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: Colors.white12),

                  // Scrollable Content
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        // Protein Selection
                        _SectionHeader(title: "Select Protein", badge: "Required"),
                        const SizedBox(height: 12),
                        _RadioOption(
                          label: "Spicy Beef",
                          subLabel: "INCL",
                          value: "beef",
                          groupValue: _selectedProtein,
                          onChanged: (val) => setState(() => _selectedProtein = val!),
                        ),
                        const SizedBox(height: 8),
                        _RadioOption(
                          label: "Fried Chicken",
                          subLabel: "INCL",
                          value: "chicken",
                          groupValue: _selectedProtein,
                          onChanged: (val) => setState(() => _selectedProtein = val!),
                        ),
                        const SizedBox(height: 8),
                        _RadioOption(
                          label: "Assorted Goat Meat",
                          subLabel: "+\$2.00",
                          subLabelColor: JollofWarsTheme.primary,
                          value: "goat",
                          groupValue: _selectedProtein,
                          onChanged: (val) => setState(() => _selectedProtein = val!),
                        ),

                        const SizedBox(height: 32),

                        // Spice Level
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("HEAT CHECK", style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold)),
                            Row(
                              children: [
                                const Icon(Icons.local_fire_department, color: JollofWarsTheme.destructive, size: 16),
                                const SizedBox(width: 4),
                                Text("MAGMA", style: theme.textTheme.headlineSmall?.copyWith(color: JollofWarsTheme.destructive)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: Colors.transparent,
                            inactiveTrackColor: Colors.white12,
                            thumbColor: JollofWarsTheme.primary,
                            trackHeight: 6,
                            trackShape: const RoundedRectSliderTrackShape(),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              gradient: const LinearGradient(colors: [Color(0xFFFCD34D), Color(0xFFEF4444)]),
                            ),
                            child: Slider(
                              value: _heatLevel,
                              min: 1,
                              max: 5,
                              onChanged: (val) => setState(() => _heatLevel = val),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("MILD", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                            Text("SPICY", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: Colors.white)),
                            Text("MAGMA", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: JollofWarsTheme.destructive)),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Add-ons
                        _SectionHeader(title: "Add-ons", subTitle: "Optional"),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _AddonCard(
                                label: "Extra Plantain",
                                price: "+\$1.50",
                                imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCux4KOjgwnCgcLii4H2OV6kVmOHhhRrFGB0dz9sHI-nDOUzekivcX1rLMs0Unpla0F3gAOzPKrMYnX6Rq-h7ysq3mXg0xsmF28Zs731m6spfPRxLWMNhw3CwBpeE-5N6uXogPW9cN9Po-Mvlc0QcFwag6A69fb27eo66E8eebg4TTB_nvokJ_32SSeQA0C0fNRwUjnKNw_hdnaKA_xPd6U5z9iM3WVBir0p-djQJ63M_vhuD0_lO1dYjHW7y7Fhp6Na2Ng-MJraTDM",
                                isSelected: _selectedAddons.contains('plantain'),
                                onTap: () => setState(() => _selectedAddons.contains('plantain') ? _selectedAddons.remove('plantain') : _selectedAddons.add('plantain')),
                              ),
                              const SizedBox(width: 12),
                              _AddonCard(
                                label: "Coleslaw",
                                price: "+\$1.00",
                                imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuC3WgT8OHn_I0vOvo9_viKlhI9oSm8aGKgAhoZnBxJlQwXCQ1MoOuUyIJSR4zGSqTu9JzcfUzWNDYxbqKiiPixQGMulEhkNPlNpyBR5t1lmr6Bw0-CRRSeUrvqB1eQbCYmpY12jaTaBwfXMDzGHOpVCrh1aArOohipE-MH0JNdAHH3bKxCLPcEFGSYScl5n4Ox2kYqTaY2tdBmCVuJ138BjrtHGzvRXFKihBEr0ZArfPS4f7olZSaFtIhrbUfKTwv_XUrGh1hD52J4L",
                                isSelected: _selectedAddons.contains('coleslaw'),
                                onTap: () => setState(() => _selectedAddons.contains('coleslaw') ? _selectedAddons.remove('coleslaw') : _selectedAddons.add('coleslaw')),
                              ),
                              const SizedBox(width: 12),
                              _AddonCard(
                                label: "Super Malt",
                                price: "+\$2.50",
                                imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBFQrxgzdVBL68pTs9hyGeGNUqtAk0a_tAEid54Ln5vONs3nKSFeWT3mq6pDVGWKre6EdqlXaKC_0IX-D60YsMMJrsOKULVtIecifRIC2be6O1PqTqPGpnsCtWu2qVT4bfiQKholdc8R9C9EDBWjQnt1tkP7cq22HgY0lh3y9qKE9pRdnSNqp2UdZ1ExZmQzU5lh8ygdL6-5vVJoHMMZDXV2cPPllIKjms_yTwgwW6e_B_bR-3IqKETfaGav0I6xl7GtocoicRHfbds",
                                isSelected: _selectedAddons.contains('malt'),
                                onTap: () => setState(() => _selectedAddons.contains('malt') ? _selectedAddons.remove('malt') : _selectedAddons.add('malt')),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Checkout Bar
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: JollofWarsTheme.surface,
                      border: Border(top: BorderSide(color: Colors.white12)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("TOTAL DAMAGE", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                                Text("\$17.00", style: theme.textTheme.displayMedium?.copyWith(color: JollofWarsTheme.primary, fontSize: 36)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("READY IN 25M", style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on, size: 14, color: Colors.white),
                                    const SizedBox(width: 4),
                                    Text("Mama Put, Lekki", style: theme.textTheme.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                                side: const BorderSide(color: Colors.white24),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.apple, size: 24),
                                SizedBox(width: 8),
                                Text("PAY", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                              ],
                            ),
                          ),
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
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? badge;
  final String? subTitle;

  const _SectionHeader({required this.title, this.badge, this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title.toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12, fontWeight: FontWeight.bold)),
        if (badge != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(color: JollofWarsTheme.primary.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
            child: Text(badge!.toUpperCase(), style: const TextStyle(color: JollofWarsTheme.primary, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        if (subTitle != null)
          Text(subTitle!.toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10)),
      ],
    );
  }
}

class _RadioOption extends StatelessWidget {
  final String label;
  final String subLabel;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;
  final Color? subLabelColor;

  const _RadioOption({
    required this.label,
    required this.subLabel,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.subLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: JollofWarsTheme.backgroundDark,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: isSelected ? JollofWarsTheme.primary : Colors.white12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: isSelected ? JollofWarsTheme.primary : JollofWarsTheme.muted),
                  ),
                  child: isSelected ? Center(child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: JollofWarsTheme.primary, shape: BoxShape.circle))) : null,
                ),
                const SizedBox(width: 12),
                Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
            Text(subLabel, style: TextStyle(fontFamily: 'Space Mono', fontSize: 12, color: subLabelColor ?? JollofWarsTheme.muted, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _AddonCard extends StatelessWidget {
  final String label;
  final String price;
  final String imageUrl;
  final bool isSelected;
  final VoidCallback onTap;

  const _AddonCard({
    required this.label,
    required this.price,
    required this.imageUrl,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 120,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: JollofWarsTheme.backgroundDark,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: isSelected ? JollofWarsTheme.primary : Colors.white12, width: isSelected ? 2 : 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 24, backgroundImage: NetworkImage(imageUrl)),
            const SizedBox(height: 8),
            Text(label.toUpperCase(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(price, style: const TextStyle(color: JollofWarsTheme.primary, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
