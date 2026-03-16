import 'package:burer_app_kyle/view/home.dart';
import 'package:flutter/material.dart';

class Experiances extends StatelessWidget {
  const Experiances({super.key});

  @override
  Widget build(BuildContext context) {
    return const ChooseExperiencePage();
  }
}

class ExperienceOption {
  final IconData icon;
  final String title;
  final String subtitle;

  const ExperienceOption({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
//firebaxse messaging (package)

class ChooseExperiencePage extends StatelessWidget {
  const ChooseExperiencePage({super.key});

  static const List<ExperienceOption> _options = [
    ExperienceOption(
      icon: Icons.shopping_bag_outlined,
      title: 'TAKE AWAY',
      subtitle: 'Order & pick up',
    ),
    ExperienceOption(
      icon: Icons.restaurant,
      title: 'DINE IN',
      subtitle: 'Enjoy your meal',
    ),
    ExperienceOption(
      icon: Icons.local_shipping_outlined,
      title: 'ONLINE DELIVERY',
      subtitle: 'Doorstep delivery',
    ),
    ExperienceOption(
      icon: Icons.event_available_outlined,
      title: 'BOOKING',
      subtitle: 'Reserve a table',
    ),
    ExperienceOption(
      icon: Icons.assignment_outlined,
      title: 'TRIP REPORT',
      subtitle: 'Delivery reports',
    ),
    ExperienceOption(
      icon: Icons.account_balance_wallet_outlined,
      title: 'POS BALANCE',
      subtitle: 'Check system balance',
    ),
    ExperienceOption(
      icon: Icons.volume_up,
      title: 'VOICE',
      subtitle: 'Voice assistant',
    ),
    ExperienceOption(
      icon: Icons.check_box_outlined,
      title: 'Confirm',
      subtitle: 'Confirm order',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF29ABE2), Color(0xFF87CEEB), Color(0xFFD6EEF8)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 28,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose Your Experience',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Select how you'd like to enjoy your order",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 32),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.98,
                  ),
                  itemCount: _options.length,
                  itemBuilder: (context, index) {
                    return _ExperienceCard(
                      option: _options[index],
                      index: index,
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final ExperienceOption option;
  final int index;

  const _ExperienceCard({required this.option, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (index == 0) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Dashbordpage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${option.title} selected'),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(option.icon, size: 36, color: Colors.black87),
            const SizedBox(height: 10),
            Text(
              option.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              option.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            const Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
