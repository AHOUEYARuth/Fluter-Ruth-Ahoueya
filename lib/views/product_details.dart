import 'package:flutter/material.dart';
import 'package:frappuccino/models/product.dart';
import 'package:frappuccino/models/size_option.dart';
//import 'package:frappuccino/models/product.dart';

class ProductDetail extends StatefulWidget {
  final Product product;
  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  SizeOption selectedOption = sizeList[2];
  int qte = 0;
  Product get product => widget.product;

  Widget productCard(String imgUrl) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: Color(0xFF00A862),
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 206, 206, 206).withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 10,
          ),
        ],
      ),
      child: OverflowBox(
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        child: Transform.translate(
          offset: Offset(0, -82),
          child: Image.asset(
            //"assets/image/frapp1.png",
            imgUrl,
            height: 480,
            width: 480,
          ),
        ),
      ),
    );
  }

  Widget sizeOption(SizeOption option) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          child: Container(
            height: 55,
            width: 55,
            //padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: option == selectedOption
                  ? Colors.green
                  : const Color.fromARGB(26, 82, 190, 154),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              Icons.local_drink_outlined,
              color: option == selectedOption ? Colors.white : Colors.green,
              size: option.size,
            ),
          ),
          onTap: () {
            selectedOption = option;
            setState(() {});
          },
        ),
        SizedBox(height: 3),
        Text(
          option.title,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
        Text(
          option.text,
          style: TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Badge(
            label: Text("2"),
            backgroundColor: Colors.green,
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.card_giftcard,
                color: Color(0xffF3E5AB),
                size: 30,
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
        title: Text(
          "Details",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(height: 150),
          Center(child: productCard(product.imgUrl)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      color: Color(0xff212121),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    product.subtitle,
                    style: TextStyle(
                      color: Color(0xff212121),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$ ${product.price}',
                    style: TextStyle(
                      color: Color(0xff2F7F34),
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    "Best Solas",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            "Size Options",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: sizeList.map((option) => sizeOption(option)).toList(),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                color: Colors.transparent,
                child: Row(
                  children: [
                    InkWell(
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.remove, color: Colors.white),
                      ),
                      onTap: () {
                        qte  == 0 ? 0 : qte--;
                        setState(() {
                        });
                      },
                    ),
                    SizedBox(width: 10),
                    Text(
                      '$qte',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 10),
                    InkWell(
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                      onTap: () {
                        qte++;
                        setState(() {});
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: Text("Add to Order"),
              ),
              //TextButton(onPressed: (){}, child: Text("Add to Oder"))
            ],
          ),
        ],
      ),
    );
  }
}
