import 'package:flutter_svg/svg.dart';
import 'package:kursach/utils/teme.dart';
import 'package:material_ui/material_ui.dart';

class CartScreen extends StatelessWidget {
  final String productName;
  final String productDescription;
  final String productPrice;
  final String productImage;
  final String productScore;
  final String productTime;

  const CartScreen({
    super.key,
    required this.productName,
    required this.productDescription,
    required this.productPrice,
    required this.productImage,
    required this.productScore,
    required this.productTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            Image.asset(
              productImage,
              height: 286,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.only(right: 45),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [SvgPicture.asset(SvgIcon.likeIcon)],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(SvgIcon.starIcon),
                        Text(
                          productScore,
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
                          productTime,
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
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: const Text(
                            "₽",
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                        Text(
                          productPrice,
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
            Row(
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 300,
                      child: Text(
                        productDescription,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),
            SizedBox(
              width: 285,
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: ThemeColors.yellow,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "Купить",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: TextColor.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 36),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'Дополнительно',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    SizedBox(width: 21),
                    Column(
                      children: [
                        const Text('Похожие', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    SizedBox(width: 26),
                    Column(
                      children: [
                        const Text('Отзывы', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 31),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(PngIcon.kofeIcon, height: 45, width: 45),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Просто кофе",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            const Text(
                              "Вкусный зерновой кофеёчек",
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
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
    );
  }
}
