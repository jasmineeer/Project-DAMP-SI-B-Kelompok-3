import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

void main() {
  runApp(const HumanitarianApp());
}

class HumanitarianApp extends StatelessWidget {
  const HumanitarianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Humanitarian Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MainLayoutScreen(),
    );
  }
}

// Helper untuk deteksi responsivitas dasar
class Responsive {
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 768;
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 && MediaQuery.of(context).size.width < 1200;
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1200;
}

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: HeaderNavigation(),
      ),
      endDrawer: Responsive.isDesktop(context) ? null : const MobileDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            NewsSection(),
            AboutSection(),
            WhoWeAreSection(),
            TabCategorySection(),
            CtaSection(),
            DonationSection(),
            TopDonorsSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}

// --- 1. HEADER / NAVIGATION BAR ---
class HeaderNavigation extends StatelessWidget {
  const HeaderNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo Section (Menggunakan logo.png)
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              if (!Responsive.isMobile(context))
                const Text(
                  "HUMANITY",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: Color(0xFF043A7C)),
                )
            ],
          ),
          // Desktop Menu Items
          if (isDesktop)
            Row(
              children: [
                _navItem("Who We Are"),
                _navItem("Our Mission"),
                _navItem("Daily News"),
                _navItem("Contact Us"),
                const SizedBox(width: 20),
                const Text("En", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF043A7C))),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF043A7C),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: const RoundedRectangleBorder(),
                  ),
                  child: const Text("Donate", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                )
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: Color(0xFF043A7C), size: 32),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
        ],
      ),
    );
  }

  Widget _navItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF043A7C)),
      ),
    );
  }
}

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF043A7C)),
            child: Text('Menu Navigation', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          ListTile(title: const Text('Who We Are'), onTap: () {}),
          ListTile(title: const Text('Our Mission'), onTap: () {}),
          ListTile(title: const Text('Daily News'), onTap: () {}),
          ListTile(title: const Text('Contact Us'), onTap: () {}),
          const Divider(),
          ListTile(title: const Text('Language: En'), onTap: () {}),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF043A7C)),
              onPressed: () {},
              child: const Text('Donate Now', style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}

// --- 2. HERO SECTION ---
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    double fontSize = Responsive.isMobile(context) ? 36 : (Responsive.isTablet(context) ? 64 : 90);

    return Container(
      width: double.infinity,
      height: Responsive.isMobile(context) ? 350 : 560,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/img1.png'), // Background Utama
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)), 
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "SAVING LIVES\nCHANGING LIVES",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: fontSize,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 3. NEWS SECTION ---
class NewsSection extends StatelessWidget {
  const NewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 64.0),
      child: LayoutBuilder(builder: (context, constraints) {
        if (Responsive.isDesktop(context)) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildNewsCards(),
          );
        } else if (Responsive.isTablet(context)) {
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: _buildNewsCards(cardWidth: constraints.maxWidth / 2 - 16),
          );
        } else {
          return Column(
            children: _buildNewsCards(cardWidth: double.infinity),
          );
        }
      }),
    );
  }

  List<Widget> _buildNewsCards({double? cardWidth}) {
    return [
      _newsCard(
        title: "Over half of South Sudan’s population faces acute hunger crisis",
        btnColor: const Color(0xFFD93445),
        imagePath: 'assets/images/img3.png', // Gambar Berita 1
        width: cardWidth,
      ),
      _newsCard(
        title: "Middle East war risks pushing 45 million more people into acute hunger",
        btnColor: const Color(0xFF3A9E5F),
        imagePath: 'assets/images/img4.png', // Gambar Berita 2
        width: cardWidth,
      ),
      _newsCard(
        title: "Acute food insecurity and malnutrition remain alarmingly high as crises deepen",
        btnColor: const Color(0xFF0863A3),
        imagePath: 'assets/images/img5.png', // Gambar Berita 3
        width: cardWidth,
      ),
    ];
  }

  Widget _newsCard({required String title, required Color btnColor, required String imagePath, double? width}) {
    return Container(
      width: width ?? 380,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF0063A3), width: 2.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.justify,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF021D3D), height: 1.3),
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: Text(
              "Read more →",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: btnColor),
            ),
          )
        ],
      ),
    );
  }
}

// --- 4. ABOUT SECTION ---
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: isMobile ? 0 : 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Hunger should not be an issue in today's world",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 34, color: Color(0xFF043A7C), height: 1.2),
                ),
                const SizedBox(height: 24),
                const Text(
                  "We bring urgent relief that saves lives during emergencies, ensuring families and communities receive the support they need in critical times. Through sustained food assistance, we help people rebuild their strength and restore hope, opening the way toward peace, encouraging stability, and promoting prosperity for those recovering from conflict, disasters, and the growing challenges of climate change.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18, color: Color(0xFF2A343F), height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 48, height: 32),
          Expanded(
            flex: isMobile ? 0 : 2,
            child: Center(
              child: Stack(
                children: [
                  Container(
                    width: 300,
                    height: 320,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF0063A3), width: 2.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: -20,
                    child: Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/img2.jpg', // Gambar Ilustrasi Samping About
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// --- 5. WHO WE ARE & MISSION (YOUTUBE INTEGRATION) ---
class WhoWeAreSection extends StatefulWidget {
  const WhoWeAreSection({super.key});

  @override
  State<WhoWeAreSection> createState() => _WhoWeAreSectionState();
}

class _WhoWeAreSectionState extends State<WhoWeAreSection> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    
    // Mengekstrak ID video '2u4otOBQWSo' dari tautan YouTube Anda
    _controller = YoutubePlayerController(
      initialVideoId: '2u4otOBQWSo',
      flags: const YoutubePlayerFlags(
        autoPlay: false, // Video tidak berputar otomatis saat halaman dibuka
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
        enableCaption: true,
      ),
    );
  }

  @override
  void deactivate() {
    _controller.pause(); // Otomatis pause jika berpindah menu
    super.deactivate();
  }

  @override
  void dispose() {
    _controller.dispose(); // Menghapus memori player
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF1A253C),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          const Text(
            "WHO WE ARE",
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 48, color: Colors.white),
          ),
          const SizedBox(height: 24),
          Container(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: const Text(
              "We are the world’s largest humanitarian organization saving lives in emergencies and using food assistance to build a pathway to peace, stability and prosperity, for people recovering from conflict, disasters and the impact of climate change.",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22, color: Color(0xFFECECEC), height: 1.4),
            ),
          ),
          const SizedBox(height: 48),
          
          // Blok Kontainer Pemutar YouTube
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 1100),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, 4))
              ]
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: YoutubePlayerBuilder(
                player: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: const Color(0xFF043A7C),
                  progressColors: const ProgressBarColors(
                    playedColor: Color(0xFF043A7C),
                    handleColor: Color(0xFF6CA7CC),
                  ),
                ),
                builder: (context, player) {
                  return player;
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}

// --- 6. TAB CATEGORY BUTTONS ---
class TabCategorySection extends StatelessWidget {
  const TabCategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 16),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: [
          _tabButton("OVERVIEW"),
          _tabButton("MISSION"),
          _tabButton("FUNDING"),
          _tabButton("PARTNERS"),
          _tabButton("ACCOUNT"),
        ],
      ),
    );
  }

  Widget _tabButton(String label) {
    return Container(
      width: 180,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF6CA7CC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF0063A3), width: 2),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Colors.white),
      ),
    );
  }
}

// --- 7. CTA BANNER ---
class CtaSection extends StatelessWidget {
  const CtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF043A7C),
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 24),
      alignment: Alignment.centerRight,
      child: const Padding(
        padding: EdgeInsets.only(right: 100.0),
        child: Text(
          "DONATE NOW!",
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 54, color: Colors.white, letterSpacing: 1.5),
        ),
      ),
    );
  }
}

// --- 8. DONATION OPTIONS ---
class DonationSection extends StatelessWidget {
  const DonationSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 64.0),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _donationCard("Monthly Donation", isMobile),
          const SizedBox(width: 32, height: 32),
          _donationCard("Single Donation", isMobile),
        ],
      ),
    );
  }

  Widget _donationCard(String title, bool isMobile) {
    return Container(
      width: isMobile ? double.infinity : 500,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFAFCFE4).withOpacity(0.5),
        border: Border.all(color: const Color(0xFF0063A3), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 26, color: Color(0xFF021D3D)),
          ),
          const SizedBox(height: 12),
          const Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
            textAlign: TextAlign.justify,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF2A343F)),
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {},
            child: const Text("Read more →", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF3A9E5F))),
          )
        ],
      ),
    );
  }
}

// --- 9. TOP DONORS ---
class TopDonorsSection extends StatelessWidget {
  const TopDonorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 64.0, horizontal: 24),
      child: Column(
        children: [
          const Text(
            "Our Top Donors",
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 42, color: Color(0xFF043A7C)),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 48,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              _donorAvatar("Top Donor 2", 'assets/images/img8.jpg'), // Foto Donor 2
              _donorAvatar("Top Donor 1", 'assets/images/img7.jpg'), // Foto Donor 1 (Tengah)
              _donorAvatar("Top Donor 3", 'assets/images/img9.png'), // Foto Donor 3
            ],
          )
        ],
      ),
    );
  }

  Widget _donorAvatar(String label, String avatarPath) {
    return Column(
      children: [
        Container(
          width: 180,
          height: 180,
          decoration: const BoxDecoration(
            color: Color(0xFF6CA7CC),
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: Image.asset(
              avatarPath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 22, color: Color(0xFF021D3D)),
        )
      ],
    );
  }
}

// --- 10. FOOTER ---
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A202C),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        children: [
          Wrap(
            spacing: 48,
            runSpacing: 32,
            alignment: WrapAlignment.spaceBetween,
            children: [
              _footerColumn("Quick Search", ["Home", "Who We Are", "Our Mission", "Daily News"]),
              _footerColumn("Get in Touch", ["Contact Us", "Our Services"]),
              _footerColumn("Our Address", ["Lorem ipsum dolor sit amet.."]),
              // Newsletter Column
              SizedBox(
                width: 280,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Newsletter", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20, color: Colors.white)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 46,
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            alignment: Alignment.centerLeft,
                            child: const TextField(
                              decoration: InputDecoration(
                                hintText: "Enter email",
                                border: InputBorder.none,
                                isDense: true,
                              ),
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                        Container(
                          width: 60,
                          height: 46,
                          color: const Color(0xFF3A9E5F),
                          child: const Icon(Icons.send, color: Colors.white),
                        )
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text("Follow Us", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20, color: Colors.white)),
                  ],
                ),
              )
            ],
          ),
          const Divider(color: Colors.grey, height: 64),
          const Text(
            "2026 © All rights reserved",
            style: TextStyle(color: Color(0xFFD6D6D6), fontSize: 16),
          )
        ],
      ),
    );
  }

  Widget _footerColumn(String title, List<String> items) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20, color: Colors.white)),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(item, style: const TextStyle(color: Color(0xFFD6D6D6), fontSize: 16)),
              )),
        ],
      ),
    );
  }
}
