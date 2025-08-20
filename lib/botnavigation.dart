import 'package:fitness_app/feeds.dart';
import 'package:flutter/material.dart';
import 'package:fitness_app/home.dart';
import 'package:fitness_app/map.dart';
import 'package:fitness_app/rewards.dart';

class Navigationbottom extends StatefulWidget {
  const Navigationbottom({super.key});

  @override
  State<Navigationbottom> createState() => _NavigationbottomState();
}

class _NavigationbottomState extends State<Navigationbottom> {
  int selectedIndex = 0;

  final List<Widget> pages = [Home(), Maplocation(), Feed(), Reward()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: selectedIndex == 0
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Home', style: TextStyle(color: Color(0xff040415))),
                      SizedBox(height: 4),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Color(0xffFF6079),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  )
                : Icon(Icons.home_filled, color: Color(0xff7F7F7F)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: selectedIndex == 1
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Map', style: TextStyle(color: Color(0xff040415))),
                      SizedBox(height: 4),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Color(0xffFF6079),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  )
                : Icon(Icons.location_on_outlined, color: Color(0xff7F7F7F)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: selectedIndex == 2
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Social',
                        style: TextStyle(color: Color(0xff040415)),
                      ),
                      SizedBox(height: 4),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Color(0xffFF6079),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  )
                : Icon(Icons.monitor_heart_rounded, color: Color(0xff7F7F7F)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: selectedIndex == 3
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Reward',
                        style: TextStyle(color: Color(0xff040415)),
                      ),
                      SizedBox(height: 4),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Color(0xffFF6079),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  )
                : Icon(Icons.stars_outlined, color: Color(0xff7F7F7F)),
            label: '',
          ),
        ],
      ),
      floatingActionButton: Container(
        margin: EdgeInsets.only(bottom: 10),
        width: 60,
        height: 60,
        child: FloatingActionButton(
          onPressed: () {
           
          },
          backgroundColor: Color(0xff040415), 
          elevation: 12,
          shape: CircleBorder(),
          child: Icon(Icons.play_arrow, color: Colors.white, size: 24),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
