import 'package:flutter/material.dart';

void main() => runApp(const MyProfileApp());

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {//untuk fix container tuh
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // nie untuk overall background dia
      backgroundColor: const Color(0xFFF0F4F8), 
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),

              // 1.nie untuk photo
              Center(
                child: Container(
                  height: 130,
                  width: 130,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50), 
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    image: const DecorationImage(
                      image: AssetImage('assets/izzati.jpg'), 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 2.nie untuk nama nga badge tuh
              const Text(
                'NUR IZZATI BT MD RAJMI ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF102A43),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.lightBlue[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
               'SOFTWARE ENGINEERING STUDENT',
                style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFF102A43),
               ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
             '"Sometimes lost in the code, but never lost in the journey"',
              textAlign: TextAlign.center,
              style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,  // looks nicer as italic!
              color: Color(0xFF486581),
              ),
            ),
            const SizedBox(height: 15),

              // 3. nie untuk personal information 
              _buildInfoCard('Birthday', '07 April 2004', Icons.cake),
              _buildInfoCard('State', 'Setiu, Terengganu', Icons.map),
              _buildInfoCard('Institution', 'UPSI', Icons.school),
              _buildInfoCard('Student ID', 'D20231106358', Icons.badge),

              const SizedBox(height: 10),

              // 4. nie untuk contact me 
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                
                child: Container( 
                  padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Color(0xFFFCFBFC).withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(25),
                      ),
                  child: Column( //alown to put title on icon
                  children: [// list of item so everthing in this bracket will be stacked top-to-bottom
                    
                    const Text(
                      "Contact Me",
                      style: TextStyle(
                        fontSize: 20, 
                        fontWeight: FontWeight.bold, 
                        color: Color(0xFF0D47A1)
                      ),
                    ),
                    const SizedBox(height: 12), // vertical gap 
                       Row(
                        children: [
                          Expanded(
                            child: _buildSmallContactBox(Icons.email, 'Email', 'izzati@email.com'),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _buildSmallContactBox(Icons.phone, 'Phone', '+60 19-844-5703'),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    )
    );
  }

  // HELPER 1: FOR THE LONG VERTICAL INFO CARDS
  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFF486581),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 18),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 15, color: Color(0xFF243B53))),
              Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  //  HELPER 2: FOR THE SIDE-BY-SIDE CONTACT BOXES 
  Widget _buildSmallContactBox(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: Color(0xFF486581), size: 20),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 13, color: Color(0XFF686963))),
          Text(
            value, 
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}