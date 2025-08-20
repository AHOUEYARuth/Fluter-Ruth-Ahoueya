import 'package:flutter/material.dart';

class Statistic {
  final IconData icon;
  final String title;
  final String kcalText;

  Statistic({
    required this.icon,
    required this.title,
    required this.kcalText,
  });
}

List<Statistic> statistics = [
  Statistic(
    icon: Icons.fitness_center,
    title: "Dumbbell",
    kcalText: "628",
  ),
  Statistic(
    icon: Icons.airline_stops_rounded,
    title: "Teadmill",
    kcalText: "235",
  ),
  Statistic(
    icon: Icons.route_outlined,
    title: "Rope",
    kcalText: "432",
  ),
];