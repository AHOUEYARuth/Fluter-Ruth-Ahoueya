import 'package:fitness_app/models/progression.dart';
import 'package:flutter/material.dart';

class ProfileJry extends StatefulWidget {
  const ProfileJry({super.key});

  @override
  State<ProfileJry> createState() => _ProfileJryState();
}

class _ProfileJryState extends State<ProfileJry> {
  Progression selectedStat = progressionList[1];

  Widget progressCard(Progression state) {
    return InkWell(
      child: Container(
        width: 90,
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
        decoration: BoxDecoration(
          color: state == selectedStat
              ? Colors.white
              : Color.fromARGB(255, 250, 176, 187),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            state.title,
            style: TextStyle(
              color: Color(0xff040415),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      onTap: () {
        setState(() {
          selectedStat = state;
        });
      },
    );
  }

  Widget planWid(String title, IconData icon) {
    return Container(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.only(right: 2),
      width: 90,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              margin: EdgeInsets.zero,
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                color: Color(0xffFF6079),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: Colors.white, size: 40),
            ),
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xff040415),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white10,
        toolbarHeight: 100,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Padding(
          padding: EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: BoxBorder.all(color: Colors.black, width: 1),
                ),
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Text(
                "Your Profile",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xff040415),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: BoxBorder.all(color: Colors.black, width: 1),
                ),
                child: IconButton(
                  icon: Icon(Icons.settings, color: Colors.black),
                  onPressed: () {
                   
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      // ignore: sized_box_for_whitespace
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ListView(
          children: [
            SizedBox(height: 10),
            Align(
              alignment: Alignment.center,
              child: SizedBox(
                height: 100,
                width: 100,
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/pro.png"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: Text(
                "Linh Nguyen",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff040415),
                ),
              ),
            ),
            SizedBox(height: 25),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Icon(
                        Icons.energy_savings_leaf_outlined,
                        color: Color(0xff000000),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "246",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xff040415),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Total Calories",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff7F7F7F),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 70),
                  Column(
                    children: [
                      Icon(Icons.person_4_outlined, color: Color(0xff000000)),
                      SizedBox(height: 8),
                      Text(
                        "682",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xff040415),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Followers",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff7F7F7F),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 35),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 250, 176, 187),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: progressionList
                    .map((state) => progressCard(state))
                    .toList(),
              ),
            ),

            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Rewards",
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xff040415),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "You've earned 4/10 of all Rewards.",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff7F7F7F),
                      ),
                    ),
                  ],
                ),
                Icon(Icons.more_vert, color: Color(0xff7F7F7F)),
              ],
            ),
            SizedBox(height: 30),
            // ignore: sized_box_for_whitespace
            Container(
              padding: EdgeInsets.zero,
              height: 125,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  planWid("7-Workout Week", Icons.star_purple500_outlined),
                  planWid(
                    "Move Goal 200%",
                    Icons.signal_cellular_4_bar_rounded,
                  ),
                  planWid("New Move Record", Icons.local_drink_rounded),
                  planWid("Longest Move Strea", Icons.star_purple500_outlined),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
