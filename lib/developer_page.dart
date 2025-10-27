import 'package:flutter/material.dart';

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});
  final String studentName = 'ຊື່ ນາມສະກຸນ ນັກສຶກສາ';
  final String studentID = 'ລະຫັດນັກສຶກສາ: XXXXXXX';
  final String department = 'ສາຂາວິຊາ: ພັດທະນາໂປຣແແກຣມເມີ';
  final String contact = 'Email: boounmy_sisime@gart.com';
  final String profileImageUrl =
      'https://scontent-bkk1-1.xx.fbcdn.net/v/t39.30808-1/564733094_1532140801554034_9058027660191710558_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=110&ccb=1-7&_nc_sid=1d2534&_nc_eui2=AeHxRN9EtD44cKESRq3CzJSNCyDt3K2xq-QLIO3crbGr5OKqQ6phLh63w8cgrWKSwkGIL5T5ZABGqLVQc2pYM3r_&_nc_ohc=lSqNH9O2nCUQ7kNvwH46Oiq&_nc_oc=AdkgeD4hFLnmGbAK_sOxEjnEh4c91XvcgLCn3MrzzBnIEJoUeXaIOFCZ_bNfFmbwZIk&_nc_zt=24&_nc_ht=scontent-bkk1-1.xx&_nc_gid=kY9Wmc44slGSJs8g4gZxkw&oh=00_AfcLMwzEoFZDhvGxE_ptOBZCZflUjOQDOzj4IFKRhZo00w&oe=68FF8191';
  // Widget ດຽວສຳລັບຂໍ້ມູນຕິດຕໍ່
  Widget _buildContactInfo(IconData icon, String text, Color color) {
    return ListTile(
      // ໃຊ້ ListTile (Widget ຫຼາກຫຼາຍ)
      leading: Icon(icon, color: color, size: 30),
      title: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const Text(
              'ຂໍ້ມູນຜູ້ພັດທະນາ',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const Divider(height: 30, thickness: 2, color: Colors.tealAccent),

            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: DecoratedBox(
                // ໃຊ້ DecoratedBox (Widget ພິເສດ/ນອກເໜືອ)
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.teal, width: 4),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  // ໃຊ້ CircleAvatar (Widget ຫຼາກຫຼາຍ)
                  radius: 80,
                  backgroundImage: NetworkImage(profileImageUrl),
                  backgroundColor: Colors.grey[200],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              studentName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.black87,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              studentID,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 30),

            // --- ຂໍ້ຄວາມສະແດງຄວາມສາມາດ ---
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.tealAccent.shade100),
              ),
              child: const Text(
                'ຂ້າພະເຈົ້າເປັນນັກສຶກສາທີ່ມັກໃນການພັດທະນາແອັບພລິເຄຊັນດ້ວຍ Flutter. ມັກການອອກແບບ UI/UX ທີ່ສວຍງາມ ແລະ ການໃຊ້ Widget ທີ່ຫຼາກຫຼາຍເພື່ອສ້າງປະສົບການທີ່ດີໃຫ້ກັບຜູ້ໃຊ້.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.teal),
              ),
            ),

            const SizedBox(height: 30),

            // --- ຂໍ້ມູນລາຍລະອຽດອື່ນໆ ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Column(
                  children: [
                    _buildContactInfo(Icons.school, department, Colors.blue),
                    _buildContactInfo(Icons.email, contact, Colors.redAccent),
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ຄວາມສາມາດ Flutter',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          LinearProgressIndicator(
                            // ໃຊ້ LinearProgressIndicator (Widget ຫຼາກຫຼາຍ)
                            value: 0.9,
                            backgroundColor: Colors.grey,
                            color: Colors.teal,
                            minHeight: 10,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'ຄວາມສາມາດ Dart',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          LinearProgressIndicator(
                            value: 0.85,
                            backgroundColor: Colors.grey,
                            color: Colors.orange,
                            minHeight: 10,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Tooltip(
                  // ໃຊ້ Tooltip (Widget ຫຼາກຫຼາຍ)
                  message: 'ໄປທີ່ GitHub',
                  child: IconButton(
                    icon: const Icon(Icons.code, size: 30, color: Colors.black),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 20),
                Tooltip(
                  message: 'ຕິດຕໍ່ຜ່ານ Email',
                  child: IconButton(
                    icon: const Icon(
                      Icons.public,
                      size: 30,
                      color: Colors.teal,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
