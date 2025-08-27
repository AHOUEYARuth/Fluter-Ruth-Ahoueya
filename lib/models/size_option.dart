class SizeOption {
  final String title;
  final String text;
  final double size;

  SizeOption({required this.title, required this.text, required this.size});
}

List<SizeOption> sizeList = [
    SizeOption(title: "Tall", text: "12 FI Oz", size: 25),
    SizeOption(title: "Grande", text: "16 FI Oz", size: 30),
    SizeOption(title: "Venti", text: "24 FI Oz", size: 35),
    SizeOption(title: "Custom", text: "-- FI Oz", size: 30),
  ];

