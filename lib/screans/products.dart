import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Products extends StatefulWidget {
  const Products({
    super.key,
    required this.image,
    required this.name,
    required this.rate,
    required this.price,
    required this.rateNum,
    this.ontap,
    this.icon,
    this.onToggle,
  });

  final String image;
  final String name;
  final double rate;
  final double rateNum;
  final double price;
  final IconData? icon;
  final Function()? ontap;
  final VoidCallback? onToggle;

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  bool isSelected = false;
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(13.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset(widget.image, width: 120, height: 150),
                ),
              ),

              /// add/remove button
              Positioned(
                bottom: 10,
                right: 10,
                child: !isSelected
                    ? GestureDetector(
                        onTap: () {
                          setState(() {
                            isSelected = true;
                            number = 1;
                          });
                          widget.onToggle?.call();
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Icon(Icons.add),
                          ),
                        ),
                      )
                    : Container(
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    number--;
                                    if (number <= 0) {
                                      number = 0;
                                      isSelected = false;
                                    }
                                  });
                                  widget.onToggle?.call();
                                },
                                child: const Icon(Icons.remove),
                              ),
                              Text(
                                "$number",
                                style: const TextStyle(fontSize: 16),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isSelected = true;
                                    number++;
                                  });
                                  widget.onToggle?.call();
                                },
                                child: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ],
          ),
          const Gap(10),
          Text(
            widget.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Gap(5),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amberAccent),
              Text(
                " ${widget.rate} (${widget.rateNum})",
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          const Gap(5),
          Text(
            "\$ ${widget.price}",
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
