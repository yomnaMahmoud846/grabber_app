import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:run_way/screans/catogry.dart';
import 'package:run_way/screans/models/Appbar/custom_appbar.dart';
import 'package:run_way/screans/products.dart';
import 'package:run_way/screans/silder/silder.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  /// Slider list
  final List<Silder> listSilder = [
    Silder(
      image: 'images/slider/image 3.png',
      title: "Up to 30% offer",
      subtitle: "Enjoy our big offer",
      color: const Color(0x8395E0BC),
    ),
    Silder(
      image: 'images/slider/image 4.png',
      title: "Up to 25% offer",
      subtitle: "Enjoy our big offer",
      color: const Color(0xA6BDCFBD),
    ),
    Silder(
      image: 'images/slider/image 5.png',
      title: "Get Same day Deliver",
      subtitle: "Enjoy our big offer",
      color: const Color(0xFFF1DFA9),
    ),
  ];

  /// Category list
  final List<Catogry> listCartogry = [
    Catogry(image: "images/New folder/image 38.png", text: "Fruits"),
    Catogry(image: "images/New folder/image 39.png", text: "Milk & egg"),
    Catogry(image: "images/New folder/image 37.png", text: "Beverages"),
    Catogry(image: "images/New folder/image 41.png", text: "Laundry"),
    Catogry(image: "images/New folder/image 36.png", text: "Vegetable"),
  ];

  /// Product list
  final List<Products> listProducts = [
    Products(
      image: "images/product/image 44.png",
      name: "Banana",
      rate: 4.8,
      price: 3.99,
      rateNum: 287,
    ),
    Products(
      image: "images/product/image 42.png",
      name: "Pepper",
      rate: 4.8,
      price: 5.99,
      rateNum: 287,
    ),
    Products(
      image: "images/product/image 44 (3).png",
      name: "Orange",
      rate: 4.8,
      price: 2.99,
      rateNum: 287,
    ),
    Products(
      image: "images/product/image 44 (4).png",
      name: "Lemon",
      rate: 4.8,
      price: 4.99,
      rateNum: 287,
    ),
  ];

  /// Basket list
  List<Map<String, dynamic>> basketList = [];

  /// Add / Remove product
  void toggelSelection(Products product, {bool increase = true}) {
    setState(() {
      final index = basketList.indexWhere(
        (item) => item['product'].name == product.name,
      );

      // لو المنتج موجود
      if (index != -1) {
        if (increase) {
          basketList[index]['count']++;
        } else {
          basketList[index]['count']--;
          if (basketList[index]['count'] <= 0) {
            basketList.removeAt(index);
          }
        }
      }

      // لو مش موجود وضغط +
      else if (increase) {
        basketList.add({'product': product, 'count': 1});
      }
    });
  }

  /// Check selected
  bool isSelected(Products product) {
    return basketList.any((item) => item['product'].name == product.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30, color: Colors.black),
              label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border, size: 30, color: Colors.black),
              label: "Favourite"),
          BottomNavigationBarItem(
              icon: Icon(Icons.search, size: 30, color: Colors.black),
              label: "Search"),
          BottomNavigationBarItem(
              icon:
                  Icon(Icons.person_2_outlined, size: 35, color: Colors.black),
              label: "Profile"),
          BottomNavigationBarItem(
              icon: Icon(Icons.menu, size: 35, color: Colors.black),
              label: "Menu"),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// AppBar
            CustomAppbar(),

            /// Slider
            CarouselSlider.builder(
              itemCount: listSilder.length,
              itemBuilder: (context, index, realIndex) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(child: listSilder[index]),
                );
              },
              options: CarouselOptions(
                height: 180,
                viewportFraction: 0.8,
                autoPlay: false,
              ),
            ),

            /// Categories
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  listCartogry.length,
                  (index) => Container(child: listCartogry[index]),
                ),
              ),
            ),

            const Gap(20),

            /// Section Title
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Fruits",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.green),
                  ),
                ],
              ),
            ),

            /// Products
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(listProducts.length, (index) {
                  final item = listProducts[index];
                  return Products(
                    image: item.image,
                    name: item.name,
                    rate: item.rate,
                    price: item.price,
                    rateNum: item.rateNum,
                    onToggle: () => toggelSelection(item),
                  );
                }),
              ),
            ),

            /// Basket Bar
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(131, 13, 53, 34),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 230,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: basketList.length,
                        itemBuilder: (context, index) {
                          final product = basketList[index]['product'];
                          final count = basketList[index]['count'];

                          return Padding(
                            padding:
                                const EdgeInsets.only(left: 10.0, top: 8),
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                GestureDetector(
                                  onTap: () => toggelSelection(product,
                                      increase: false),
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(product.image),
                                    ),
                                  ),
                                ),
                                if (count > 0)
                                  Positioned(
                                    right: 0,
                                    top: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        "$count",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const Spacer(),

                    Container(width: 1, height: 50, color: Colors.white),
                    const Gap(5),

                    const Text(
                      "View Basket",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    const Gap(5),

                    Badge(
                      textColor: Colors.red,
                      label: Text(
                        basketList.length.toString(),
                        style:
                            const TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      child: SvgPicture.asset(
                        "images/svg/Icons.svg",
                        color: Colors.white,
                      ),
                    ),

                    const Gap(8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
