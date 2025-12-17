import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Rawnote Butcher',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'ร้านขายเนื้อคุณภาพเยี่ยม\nเปิดทุกวัน 08:00 - 20:00',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          const Text(
            'เจ้าของร้าน',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/owner.jpg'), // ใส่รูปเจ้าของร้าน
          ),
          const SizedBox(height: 20),
          const Text(
            'ลูกมือ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/assistant.jpg'), // ใส่รูปลูกมือ
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 10),
          const ListTile(
            leading: Icon(Icons.location_on, color: Colors.brown),
            title: Text('ที่อยู่ร้าน'),
            subtitle: Text('ซ.พหลโยธิน52 สะพานใหม่ แขวงคลองถนน เขตสายไหม กรุงเทพมหานคร 10220'),
          ),
          const ListTile(
            leading: Icon(Icons.phone, color: Colors.brown),
            title: Text('โทรศัพท์'),
            subtitle: Text('088-xxx-xxxx'),
          ),
          const ListTile(
            leading: Icon(Icons.email, color: Colors.brown),
            title: Text('อีเมล'),
            subtitle: Text('rawnotebutcher@gmail.com'),
          ),
        ],
      ),
    );
  }
}
