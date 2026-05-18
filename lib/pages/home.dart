import 'package:flutter/material.dart';
import '../widgets/members.dart';
import 'about.dart';
import 'favorites.dart';
import '../widgets/member_detail.dart';



class MyWidget extends StatefulWidget {
  final VoidCallback toggleTheme;
  final ThemeMode themeMode;

  const MyWidget({
    super.key,
    required this.toggleTheme,
    required this.themeMode,
  });

  @override
  State<MyWidget> createState() => _MyWidgetState();
  }


class _MyWidgetState extends State<MyWidget> {
  int selectedIndex = 0;

  ThemeMode _themeMode = ThemeMode.light;
    void toggleTheme() {
  setState(() {_themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  });
}

  List<Widget> get pages => [
    ListView.builder(
      itemCount: members.length,
      itemBuilder: (context, index) {
        return MemCard(member: members[index]);
      },
    ),
    FavoritesPage(),
    AboutPage(),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {


    
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
    IconButton(
      icon: Icon(
        widget.themeMode == ThemeMode.dark
            ? Icons.light_mode
            : Icons.dark_mode,
      ),
      onPressed: widget.toggleTheme,
    )
  ],
        title: Center(child: Text("BTS Members")),
        backgroundColor: const Color.fromARGB(235, 164, 15, 238),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
        ],
      ),
    );
  }
}

class MemCard extends StatelessWidget {
  final Member member;
  final List<String> favoriteMembers;
  final VoidCallback onFavoriteChanged;

  const MemCard({required this.member, required this.favoriteMembers, required this.onFavoriteChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MemberDetailPage(member: member),
          ),
        );
      },

        child: Card(
          color: const Color.fromARGB(215, 170, 75, 220),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(member.imagepath),
                ),
                SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      member.name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(94, 19, 71, 241),
                      ),
                    ),
                    Text(
                      member.role,
                      style: TextStyle(
                        fontSize: 18,
                        color: const Color.fromARGB(255, 75, 7, 192),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
  }
}
