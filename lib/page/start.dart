import 'package:flutter_svg/svg.dart';
import 'package:kursach/Content/cartcontent.dart';
import 'package:kursach/page/sidebar_screen.dart';
import 'package:kursach/utils/teme.dart';
import 'package:material_ui/material_ui.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBarPage(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 170,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Builder(
                  builder: (context) => GestureDetector(
                    onTap: () => Scaffold.of(context).openDrawer(),
                    child: SvgPicture.asset(SvgIcon.menuIcon),
                  ),
                ),
                SizedBox(width: 15),
                const Text('Челябинск', style: TextStyle(fontSize: 16)),
                SizedBox(width: 16),
                const Spacer(),
                SizedBox(width: 90),
                SvgPicture.asset(SvgIcon.korzinkaIcon),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    SvgPicture.asset(SvgIcon.znakIcon),
                    SizedBox(height: 5),
                    const Text('Все', style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(width: 35),
                Column(
                  children: [
                    SvgPicture.asset(SvgIcon.pizzaIcon),
                    SizedBox(height: 5),
                    const Text('Пицца', style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(width: 35),
                Column(
                  children: [
                    SvgPicture.asset(SvgIcon.kebabIcon),
                    SizedBox(height: 5),
                    const Text('Кебаб', style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(width: 35),
                Column(
                  children: [
                    SvgPicture.asset(SvgIcon.vopperIcon),
                    SizedBox(height: 5),
                    const Text('Бургер', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      body: const TheCardContent(),
    );
  }
}
