import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vikn_codes/Controller/Bottom/bottom.dart';
import 'package:vikn_codes/View/Homepage/Homepage.dart';
import 'package:vikn_codes/View/Profile/Profile.dart';

class NavbarBottom extends StatelessWidget {
  NavbarBottom({Key? key}) : super(key: key);

  final List<Widget> quizmate = [Homepage(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    final navProvider = Provider.of<BottomNavProvider>(context);

    return Scaffold(
      body: quizmate[navProvider.currentIndex],
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E1E1E), Color(0xFF2A2A2A)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 20,
              offset: Offset(0, -5),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              spreadRadius: 1,
              blurRadius: 15,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            currentIndex: navProvider.currentIndex,
            onTap: (index) => navProvider.updateIndex(index),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey[500],
            selectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 0.5,
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 12,
            ),
            elevation: 0,
            items: [
              _buildNavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                label: 'Home',
                isSelected: navProvider.currentIndex == 0,
                color: Colors.purple,
              ),

              _buildNavItem(
                icon: Icons.person_outline_rounded,
                activeIcon: Icons.person_rounded,
                label: 'Profile',
                isSelected: navProvider.currentIndex == 2,
                color: Colors.orange,
              ),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isSelected,
    required Color color,
  }) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          icon,
          size: 26,
          color: isSelected ? Colors.blueAccent : Colors.grey,
        ),
      ),
      activeIcon: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Icon(activeIcon, size: 28, color: Colors.white),
      ),
      label: label,
    );
  }
}
