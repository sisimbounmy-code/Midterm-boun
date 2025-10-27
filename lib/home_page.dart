import 'package:flutter/material.dart';

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  // Widget ດຽວສຳລັບປຸ່ມນຳທາງ
  Widget _buildNavigationCard(
    BuildContext context,
    String title,
    String route,
    IconData icon,
    Color color,
  ) {
    // ໃຊ້ InkWell (Widget ຫຼາກຫຼາຍ)
    return InkWell(
      onTap: () {
        Navigator.of(context).pushReplacementNamed(route);
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color.withOpacity(0.1),
            border: Border.all(color: color, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 50, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // --- Hero Section ພ້ອມ Banner ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(20),
              // ໃຊ້ BoxShadow (ຄະແນນພິເສດ)
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ຍິນດີຕ້ອນຮັບ',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'ສູ່ແອັບພລິເຄຊັນ Flutter ທີ່ພັດທະນາໂດຍນັກສຶກສາ.',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                const SizedBox(height: 15),
                // ໃຊ້ ElevatedButton (Widget ຫຼາກຫຼາຍ)
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed('/developer');
                  },
                  icon: const Icon(Icons.star, color: Colors.white),
                  label: const Text(
                    'ເບິ່ງຂໍ້ມູນຜູ້ພັດທະນາ',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'ການນຳທາງດ່ວນ',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const Divider(thickness: 1.5),

          // --- Navigation Grid ---
          // ໃຊ້ GridView.count (Widget ຫຼາກຫຼາຍ)
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            physics: const NeverScrollableScrollPhysics(),
            children: <Widget>[
              _buildNavigationCard(
                context,
                'ໄປໜ້າສິນຄ້າ',
                '/products',
                Icons.shopping_bag,
                Colors.blueAccent,
              ),
              _buildNavigationCard(
                context,
                'ຮູ້ຈັກ Developer',
                '/developer',
                Icons.code,
                Colors.purple,
              ),
            ],
          ),

          const SizedBox(height: 30),

          // --- Footer Section ---
          const Center(
            child: Text(
              'ແອັບພັດທະນາດ້ວຍ Flutter ເພື່ອການຮຽນຮູ້',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
