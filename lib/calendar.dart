import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  DateTime selectedDate = DateTime.utc(2021, 07, 08);

  void _daySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      selectedDate = day;
    });
  }

  Widget calendar() {
    return Container(
      padding: EdgeInsets.all(5),
      child: TableCalendar(
        rowHeight: 40,
        daysOfWeekHeight: 30,
        headerVisible: false,
        availableGestures: AvailableGestures.all,
        onDaySelected: _daySelected,
        selectedDayPredicate: (day) => isSameDay(selectedDate, day),
        focusedDay: selectedDate,
        firstDay: DateTime.utc(2021, 01, 01),
        lastDay: DateTime.utc(2025, 12, 31),

        startingDayOfWeek: StartingDayOfWeek.saturday,

        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Color(0xffFF6079),
            shape: BoxShape.circle,
          ),
          defaultTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xff040415),
            fontWeight: FontWeight.w400,
          ),
          weekendTextStyle: TextStyle(
            fontSize: 14,
            color: Color(0xff040415),
            fontWeight: FontWeight.w400,
          ),
          outsideTextStyle: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w400,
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
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget userProfile(String imgUrl) {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        height: 38,
        width: 38,
        child: Container(
          //margin: EdgeInsets.only(left: leftmargin, right: rightmargin),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imgUrl),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 2 / 3,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/quicklyblob.png"),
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
                            borderRadius: BorderRadius.circular(30),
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              // ignore: unnecessary_string_interpolations
                              "${DateFormat('EEEE').format(selectedDate)}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xff040415),
                                fontWeight: FontWeight.w400,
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
                child: Image.asset("assets/images/doublecircle.png"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

