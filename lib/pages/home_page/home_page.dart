import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:weather_finder/constants/global.dart';
import 'package:weather_finder/controllers/main_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var date = DateFormat("yMMMMd").format(DateTime.now());
    var theme = Theme.of(context);
    MainController controller = Get.put(MainController());
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: date.text.color(theme.primaryColor).make(),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        actions: [
          IconButton(
            onPressed: () {
              controller.changeTheme();
            },
            icon: Icon(
              controller.isDark.value ? Icons.light_mode : Icons.dark_mode,
              color: theme.iconTheme.color,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: theme.iconTheme.color),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Text using Velocity_x
              "Surat".text
                  .fontFamily("poppin_bold")
                  .size(36)
                  .letterSpacing(3)
                  .make(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/weather/01d.png", height: 80, width: 80),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "37${Global.degree}",
                          style: TextStyle(
                            fontSize: 64,
                            fontFamily: "poppin",
                            color: Vx.gray900,
                          ),
                        ),
                        TextSpan(
                          text: "Sunny",
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: 3,
                            fontFamily: "poppin_light",
                            color: Vx.gray900,
                          ),
                        ),
                        TextSpan(),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: null,
                    label: "41${Global.degree}".text.make(),
                    icon: Icon(Icons.expand_less_rounded, color: Vx.gray400),
                  ),
                  TextButton.icon(
                    onPressed: null,
                    label: "26${Global.degree}".text.make(),
                    icon: Icon(Icons.expand_more_rounded, color: Vx.gray400),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(3, (index) {
                  List iconList = [
                    "assets/icons/clouds.png",
                    "assets/icons/humidity.png",
                    "assets/icons/windspeed.png",
                  ];
                  var values = ["70%", "40%", "3.5km/h"];
                  return Column(
                    children: [
                      Image.asset(iconList[index], height: 60, width: 60)
                          .box
                          .gray200
                          .padding(EdgeInsetsGeometry.all(8))
                          .roundedSM
                          .make(),
                      10.heightBox,
                      values[index].text.gray400.make(),
                    ],
                  );
                }),
              ),
              10.heightBox,
              Divider(),
              10.heightBox,
              SizedBox(
                height: 150,
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: 6,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: Global.cardColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          "${index + 1} AM".text.gray200.make(),
                          Image.asset("assets/weather/09n.png", width: 80),
                          "38${Global.degree}".text.white.make(),
                        ],
                      ),
                    );
                  },
                ),
              ),
              10.heightBox,
              Divider(),
              10.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  "Next 7 Days".text.semiBold.size(16).make(),
                  TextButton(onPressed: () {}, child: "View ALl".text.make()),
                ],
              ),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 7,
                itemBuilder: (context, index) {
                  String day = DateFormat(
                    "EEEE",
                  ).format(DateTime.now().add(Duration(days: index + 1)));
                  return Card(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: day.text.semiBold.make()),
                          Expanded(
                            child: TextButton.icon(
                              onPressed: null,
                              label: "26${Global.degree}".text.gray800.make(),
                              icon: Image.asset(
                                "assets/weather/50n.png",
                                width: 40,
                              ),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "38${Global.degree} / ",
                                  style: TextStyle(
                                    color: Vx.gray800,
                                    fontFamily: "poppin",
                                    fontSize: 16,
                                  ),
                                ),
                                TextSpan(
                                  text: "24${Global.degree}",
                                  style: TextStyle(
                                    color: Vx.gray600,
                                    fontFamily: "poppin",
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
