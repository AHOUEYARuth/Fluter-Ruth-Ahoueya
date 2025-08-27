import 'package:flutter/material.dart';
import 'package:frappuccino/models/product.dart';
import 'package:frappuccino/models/category.dart';
//import 'dart:math' as math;

import 'package:frappuccino/views/product_details.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  PageController pageController = PageController(
    viewportFraction: .60,
    initialPage: 0,
  );
  int currentPage = 0;
  int selectedCategoryIndex = 1;
  List<CategoryModel> categoryList = categories;


  List<Product> get filterProduct => productList
      .where(
        (product) =>
            product.categorie.contains(categoryList[selectedCategoryIndex]),
      )
      .toList();

  Widget categoryItem(CategoryModel category, int index, bool isSelected) {
    Widget categoryWidget = InkWell(
      onTap: () {
        setState(() {
          selectedCategoryIndex = index;
          currentPage = 0;
          pageController = PageController(
            viewportFraction: .60,
            initialPage: 0,
          );
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isSelected
                  ? Color.fromARGB(255, 204, 180, 82)
                  : Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              category.icon,
              color: isSelected
                  ? Colors.white
                  : Color.fromARGB(255, 204, 180, 82),
              size: 30,
            ),
          ),
          SizedBox(height: 3),
          Text(
            category.name,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );

    if (category.transformOffsetY != 0) {
      return Transform.translate(
        offset: Offset(0, category.transformOffsetY),
        child: categoryWidget,
      );
    }

    return categoryWidget;
  }

  Widget productCard(Product product, bool isActive) {
    return InkWell(
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: 5,
        ).add(EdgeInsets.only(top: 120)),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 133, 190, 135),
          shape: BoxShape.circle,
        ),
        child: OverflowBox(
          maxWidth: double.infinity,
          maxHeight: double.infinity,
          child: Transform.translate(
            offset: Offset(0, -50),
            child: Image.asset(product.imgUrl, width: 400, height: 466,),
          ),
        ),
      ),
      onTap: () {
        Get.to(() => ProductDetail(product: product));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Product> currentProducts = filterProduct;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Padding(
          padding: EdgeInsets.all(10),
          child: ListTile(
            contentPadding: EdgeInsets.all(0),
            leading: Icon(
              Icons.coffee_sharp,
              color: Color(0xffF3E5AB),
              size: 35,
            ),
            title: Text(
              'Qahwa',
              style: TextStyle(
                color: Color(0xff212121),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Space',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            trailing: Badge(
              label: Text("0"),
              backgroundColor: Colors.green,
              child: IconButton(
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => ProductDetail()),
                  // );
                },
                icon: Icon(
                  Icons.card_giftcard,
                  color: Color(0xffF3E5AB),
                  size: 30,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 35, bottom: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Smooth Out",
                  style: TextStyle(
                    color: Color(0xff212121),
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "Your Everyday",
                  style: TextStyle(
                    color: Color(0xff212121),
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: MediaQuery.of(context).size.height * 2.2 / 3,
            width: double.infinity,
            padding: EdgeInsets.only(top: 20),
            decoration: BoxDecoration(
              color: Color(0xFF00A862),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(200),
                topLeft: Radius.circular(200),
              ),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  padding: EdgeInsets.only(left: 30, right: 35, bottom: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(200),
                      topLeft: Radius.circular(200),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ...categoryList.asMap().entries.map(
                            (entry) => categoryItem(
                              entry.value,
                              entry.key,
                              selectedCategoryIndex == entry.key,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Positioned(
                  child: Container(
                    margin: EdgeInsets.only(top: 130),
                    clipBehavior: Clip.none,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 1, 182, 106),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(200),
                        topLeft: Radius.circular(200),
                      ),
                    ),
                    child: currentProducts.isEmpty
                        ? SizedBox(
                            height: 400,
                            child: Center(
                              child: Text(
                                "Aucun produit disponible",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              Container(
                                height: 280,
                                clipBehavior: Clip.none,
                                child: PageView.builder(
                                  controller: pageController,
                                  scrollDirection: Axis.horizontal,
                                  onPageChanged: (index) {
                                    setState(() {
                                      currentPage = index;
                                    });
                                  },
                                  itemCount: currentProducts.length,
                                  itemBuilder: (context, index) {
                                    bool isActive = index == currentPage;
                                    return Transform.scale(
                                      scale: isActive ? 1.0 : 0.85,
                                      child: Transform.translate(
                                        offset: Offset(0, isActive ? -50 : 20),
                                        child: productCard(
                                          currentProducts[index],
                                          isActive,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              SizedBox(height: 10),

                              Text(
                                currentProducts[currentPage].name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),

                              Text(
                                currentProducts[currentPage].subtitle,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                "\$${currentProducts[currentPage].price.toStringAsFixed(2)}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(height: 20),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  currentProducts.length,
                                  (index) => Container(
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    width: index == currentPage ? 12 : 8,
                                    height: index == currentPage ? 12 : 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: index == currentPage
                                          ? Colors.white
                                          // ignore: deprecated_member_use
                                          : Colors.white.withOpacity(0.4),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}