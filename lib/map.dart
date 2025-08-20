import 'package:flutter/material.dart';
import 'package:universe/universe.dart';

class Maplocation extends StatefulWidget {
  const Maplocation({super.key});

  @override
  State<Maplocation> createState() => _MaplocationState();
}

class _MaplocationState extends State<Maplocation> {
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
    return Stack(
      children: [
        SizedBox.expand(
          child: U.GoogleMap(
            center: [6.4000, 2.3500],
            type: GoogleMapType.Terrain,
            zoom: 11,
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Container(
            padding: EdgeInsets.only(top: 30, left: 30, right: 30, bottom: 80),
            width: double.infinity,
            //height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: SizedBox(
                    width: 115,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        userProfile("assets/images/user1.jpg"),
                        userProfile("assets/images/user2.jpg"),
                        userProfile("assets/images/user3.jpg"),
                      ],
                    ),
                  ),
                  title: Text(
                    "Indoor Run",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff040415),
                    ),
                  ),
                  subtitle: Text(
                    "20km",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600],
                    ),
                  ),
                  trailing: Icon(
                    Icons.more_vert,
                    size: 25,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 1,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xff9F9F9F),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 252, 226, 230),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.directions_walk_sharp,
                        color: Color(0xffFF6079),
                        size: 25,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Elapsed time",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff7F7F7F),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "00 : 30 : 24",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xff040415),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Distance",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff7F7F7F),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              "12.5km",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff040415),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "/20km",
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
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
