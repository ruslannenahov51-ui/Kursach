import 'package:flutter_svg/svg.dart';
import 'package:kursach/page/cartscreen.dart';
import 'package:kursach/utils/teme.dart';
import 'package:material_ui/material_ui.dart';

class Cartview extends StatelessWidget {
  final String name;
  final String description;
  final String score;
  final String time;
  final String price;
  final String imagePathCard;
  const Cartview({
    super.key,
    required this.name,
    required this.description,
    required this.score,
    required this.time,
    required this.price,
    required this.imagePathCard,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      color: ThemeColors.white,
      child: Column(
        children: [
          Image.asset(
            imagePathCard,
            height: 375,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(SvgIcon.starIcon),
                      Text(
                        score,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        "(100+)",
                        style: TextStyle(fontSize: 14, color: TextColor.gray),
                      ),
                      SizedBox(width: 16),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(" мин", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 60),
              Row(
                children: [
                  Row(
                    children: [
                      // SvgPicture.asset('assets/svg/ruble.svg'),
                      const Text("₽", style: TextStyle(fontSize: 13)),
                      Text(
                        price,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    productName: name,
                    productDescription: description,
                    productPrice: price,
                    productImage: imagePathCard,
                    productScore: score,
                    productTime: time,
                  ),
                ),
              );
            },
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
              decoration: BoxDecoration(
                color: ThemeColors.yellow,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                "Купить",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 45),
        ],
      ),
    );
  }
}
