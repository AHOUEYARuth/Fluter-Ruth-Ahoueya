//import 'package:fitness_app/calendar.dart';
import 'package:intl/intl.dart';
//import 'package:fitness_app/map.dart';
import 'package:fitness_app/models/statistic.dart';
import 'package:fitness_app/profile_journey.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Statistic selectedStat = statistics[0];
  DateTime selectedDate = DateTime.now();
  DateTime focusedDay = DateTime.now();

  Widget bar(Color color, double height) {
    return Container(
      height: 140,
      width: 18,
      decoration: BoxDecoration(
        color: Color(0xffE9EDF7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget card(Statistic state) {
    return InkWell(
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 10),
        width: 110,
        //height: 200,
        decoration: BoxDecoration(
          color: state == selectedStat ? Color(0xffFF6079) : Colors.white10,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            state != selectedStat
                ? Container(
                    margin: EdgeInsets.only(bottom: 10),
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(color: Colors.black),
                  )
                : SizedBox(height: 1),
            Icon(
              state.icon,
              color: state == selectedStat ? Colors.white : Colors.black,
              size: 30,
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  state.kcalText,
                  style: TextStyle(
                    color: state == selectedStat ? Colors.white : Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  "kcal",
                  style: TextStyle(
                    color: state == selectedStat ? Colors.white : Colors.black,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(
              state.title,
              style: TextStyle(
                color: state == selectedStat
                    ? Colors.grey.shade300
                    : Colors.black,
                fontSize: 16,
              ),
            ),
          ],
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
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              margin: EdgeInsets.zero,
              width: 70,
              height: 70,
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

  void daySelected(DateTime day, DateTime focusedDay) {
    selectedDate = day;
    this.focusedDay = focusedDay;
    setState(() {});
  }

  Widget calendar() {
    return Container(
      padding: EdgeInsets.all(5),
      child: TableCalendar<dynamic>(
        rowHeight: 40,
        daysOfWeekHeight: 30,
        headerVisible: false,
        availableGestures: AvailableGestures.all,
        onDaySelected: daySelected,
        selectedDayPredicate: (day) => isSameDay(selectedDate, day),
        focusedDay: focusedDay,
        firstDay: DateTime.utc(2021, 01, 01),
        lastDay: DateTime.utc(2025, 12, 31),

        startingDayOfWeek: StartingDayOfWeek.saturday,

        calendarStyle: CalendarStyle(
          todayTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xffFFffff),
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.none,
          ),
          todayDecoration: BoxDecoration(
            color: Color.fromARGB(255, 202, 113, 127),
            shape: BoxShape.circle,
          ),
          selectedTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xffFFffff),
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.none,
          ),
          selectedDecoration: BoxDecoration(
            color: Color(0xffFF6079),
            shape: BoxShape.circle,
          ),

          defaultTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xff040415),
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.none,
          ),
          weekendTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xff040415),
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.none,
          ),
          outsideTextStyle: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.none,
          ),
          cellAlignment: Alignment.center,
          cellPadding: EdgeInsets.zero,
        ),

        calendarBuilders: CalendarBuilders(
          dowBuilder: (context, day) {
            bool isSelectedDayOfWeek = day.weekday == selectedDate.weekday;

            return Center(
              child: Text(
                DateFormat('E').format(day).substring(0, 3),
                style: TextStyle(
                  fontSize: 14,
                  color: isSelectedDayOfWeek
                      ? Color(0xff040415)
                      : Color(0xffFF6079),
                  decoration: TextDecoration.none,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white10,
          height: 150,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, right: 12, left: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileJry()),
                    );
                  },
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage(
                          "assets/images/profile.png",
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Image.asset(
                          "assets/images/icon.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                title: Text(
                  "Hello Linh!",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xff7F7F7F),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                subtitle: Text(
                  DateFormat('EEEE, dd MMMM').format(focusedDay),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff040415),
                  ),
                ),
                trailing: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Stack(
                          children: [
                            Container(
                              height:
                                  MediaQuery.of(context).size.height * 1.75 / 3,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/quicklyblob.png",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                color: Color.fromARGB(255, 250, 186, 195),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(40),
                                  bottomRight: Radius.circular(40),
                                ),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: 50),
                                  Row(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(left: 20),
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            width: 1,
                                          ),
                                        ),
                                        child: IconButton(
                                          icon: Icon(
                                            Icons.arrow_back_ios,
                                            color: Color(0xff040415),
                                            size: 14,
                                          ),
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                      SizedBox(width: 60),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            // ignore: unnecessary_string_interpolations
                                            "${DateFormat('EEEE').format(selectedDate)}",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xff040415),
                                              fontWeight: FontWeight.w400,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            // ignore: unnecessary_string_interpolations
                                            "${DateFormat('dd MMMM').format(selectedDate)}",
                                            style: TextStyle(
                                              fontSize: 18,
                                              color: Color(0xff040415),
                                              fontWeight: FontWeight.w700,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20),
                                  calendar(),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Image.asset(
                                "assets/images/doublecircle.png",
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      size: 20,
                      color: Color(0xff040415),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        
        Expanded(
          child: ListView(
            padding: EdgeInsets.only(top: 10),
            children: [
              Column(
                children: [
                  //SizedBox(height: 15),
                  Text(
                    "1 883 Kcal",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff040415),
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    "Total Kilocalories ",
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xff7F7F7F),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 25),
                width: double.infinity,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              "7580 m",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff040415),
                              ),
                            ),
                            //SizedBox(height: 2 ),
                            Text(
                              "Distance",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff7F7F7F),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "9832",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff040415),
                              ),
                            ),
                            //SizedBox(height: 2 ),
                            Text(
                              "Steps",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff7F7F7F),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "1248",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff040415),
                              ),
                            ),
                            //SizedBox(height: 2 ),
                            Text(
                              "Points",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff7F7F7F),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Stack(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            bar(Color(0xff000000), 80),
                            bar(Color(0xffFF6079), 50),
                            bar(Color(0xff000000), 100),
                            bar(Color(0xffFF6079), 70),
                            bar(Color(0xff000000), 120),
                            bar(Color(0xffFF6079), 120),
                            bar(Color(0xff000000), 80),
                          ],
                        ),
                        Positioned(
                          top: 0,
                          right: 30,
                          child: Container(
                            width: 140,
                            decoration: BoxDecoration(
                              color: Color(0xff000000),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              leading: Icon(
                                Icons.fitness_center,
                                color: Colors.white,
                                size: 20,
                              ),
                              title: Text(
                                "Dumbbell",
                                style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                "628 kcal",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    // ignore: sized_box_for_whitespace
                    Container(
                      height: 115,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: statistics
                            .map((state) => card(state))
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
                              "My Plan",
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xff040415),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "July 2021",
                              style: TextStyle(
                                fontSize: 16,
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

                    //          *** ****** Home Scroll2 ***************************

                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        top: 15,
                        bottom: 25,
                        left: 15,
                        right: 15,
                      ),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 250, 176, 187),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              radius: 30,
                              backgroundColor: Color(0xffFF6079),
                              child: Icon(
                                Icons.energy_savings_leaf_outlined,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              "WEEK 1",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff7F7F7F),
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Body Weight",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xff040415),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  "Workout 1 of 5",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff040415),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: ListTile(
                              leading: Icon(Icons.double_arrow_sharp),
                              title: Text(
                                "Next exercise",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff7F7F7F),
                                ),
                              ),
                              subtitle: Text(
                                "Lower Strength",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xff040415),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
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
                              "Recent Plan",
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xff040415),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "July 2021",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff7F7F7F),
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "See All",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xff000000),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    // ignore: sized_box_for_whitespace
                    Container(
                      padding: EdgeInsets.zero,
                      height: 125,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          planWid("Special", Icons.star_purple500_outlined),
                          planWid(
                            "Beach Rea...",
                            Icons.signal_cellular_4_bar_rounded,
                          ),
                          planWid("Full - Body", Icons.local_drink_rounded),
                          planWid("Challenge", Icons.star_purple500_outlined),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}