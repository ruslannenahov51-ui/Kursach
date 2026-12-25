import 'package:kursach/view/cartview.dart';
import 'package:material_ui/material_ui.dart';

class TheCardContent extends StatelessWidget {
  const TheCardContent({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Cartview(
          name: "Дерзкая Марго",
          description: "1. Et consectetur commodo ut consectetur ex nulla voluptate commodo ipsum incididunt qui dolor. ",
          score: "4,5", 
          time: "25-30",
          price: "300",
          imagePathCard: 'assets/jpg/pizzamargo.jpg',
        ),
        Cartview(
          name: "Горячий парень",
          description: "2. Et consectetur commodo ut consectetur ex nulla voluptate commodo ipsum incididunt qui dolor. ",
          score: "4,5", 
          time: "25-30",
          price: "300",
          imagePathCard: 'assets/jpg/myaso.jpg',
        ),
        Cartview(
          name: "Вкусняшка Миа",
          description: "3. Et consectetur commodo ut consectetur ex nulla voluptate commodo ipsum incididunt qui dolor. ",
          score: "4,5", 
          time: "25-30",
          price: "300",
          imagePathCard: 'assets/jpg/miya.jpg',
        ),
        Cartview(
          name: "Сытый Питт",
          description: "4. Et consectetur commodo ut consectetur ex nulla voluptate commodo ipsum incididunt qui dolor. ",
          score: "4,5", 
          time: "25-30",
          price: "300",
          imagePathCard: 'assets/jpg/sityapit.jpg',
        ),
      ],
    );
  }
}