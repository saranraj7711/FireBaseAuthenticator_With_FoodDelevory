import 'package:flutter/material.dart';

import 'colors.dart';
import 'drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  double valueX = 0.0;
  double valuey = 0.0;
  double scale = 1;
  bool togle = false;

  late AnimationController animatecontrol;
  @override
  void initState() {
    animatecontrol =
        AnimationController(vsync: this, duration: Duration(milliseconds: 700));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      DrawerMenu(),
      AnimatedContainer(
        duration: Duration(milliseconds: 700),
        transform: Matrix4.translationValues(valueX, valuey, 0)..scale(scale),
        child: ClipRRect(
          borderRadius: (togle)
              ? BorderRadius.circular(10.0)
              : BorderRadius.circular(0.0),
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  setState(() {
                    if (togle = !togle) {
                      valueX = 200;
                      valuey = 80;
                      scale = 0.8;
                      animatecontrol.forward();
                    } else {
                      valueX = 0;
                      valuey = 0;
                      scale = 1;
                      animatecontrol.reverse();
                    }
                  });
                },
                icon: AnimatedIcon(
                  icon: AnimatedIcons.menu_arrow, color: Colors.black,
                  progress: animatecontrol,

                  // size: 72.0,
                  // semanticLabel: 'Show menu',
                ),
                // my testing
                // icon: (togle)
                //     ? Icon(
                //         Icons.arrow_back,
                //         color: Colors.black,
                //       )
                //     : Icon(
                //         Icons.menu,
                //         color: Colors.black,
                //       ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0.0,
              title: Column(
                // mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delivering to',
                    style: TextStyle(color: Colors.black26, fontSize: 14),
                  ),
                  InkWell(
                    onTap: () {
                      print('checking');
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Current Location',
                          style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: primary,
                          size: 35.0,
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            margin: EdgeInsets.symmetric(vertical: 5.0),
                            padding: EdgeInsets.only(left: 5.0),
                            decoration: BoxDecoration(
                                color: Colors.black12,
                                borderRadius: BorderRadius.circular(20.0)),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20.0),
                              onTap: () {
                                print('hwll0');
                              },
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: Colors.grey,
                                  ),
                                  Text(
                                    'Search Foods',
                                    style: TextStyle(
                                        color: Colors.black38, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.filter_alt_outlined,
                              color: primary,
                              size: 30.0,
                            ))
                      ],
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      height: 115,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(
                                      left: 5.0,
                                      right: 5.0,
                                      top: 10.0,
                                      bottom: 10.0),
                                  height: 70,
                                  width: 70,
                                  child: Image.asset(items[index].images!),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: Colors.green.withOpacity(0.10),),
                                ),
                                Text(
                                  items[index].title!,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black54),
                                ),
                              ],
                            );
                          }),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Text(
                        'Popular',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // SingleChildScrollView(
                    //   child: Column(
                    //     children: [
                    //       ListView.builder(
                    //           scrollDirection: Axis.vertical,
                    //           shrinkWrap: true,
                    //           itemCount: popularList.length,
                    //           itemBuilder: (context, index) {
                    //             return Column(
                    //               children: [
                    //                 Container(
                    //                   decoration: BoxDecoration(
                    //                       color: Colors.grey.shade200,
                    //                       borderRadius: BorderRadius.circular(10.0),
                    //                       boxShadow: [
                    //                         BoxShadow(
                    //                             color: Colors.grey.shade300,
                    //                             spreadRadius: 5.0,
                    //                             blurRadius: 5.0)
                    //                       ]),
                    //                   child: Column(
                    //                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                     children: [
                    //                       Container(
                    //                         margin: EdgeInsets.only(top: 0),
                    //                         height: 200,
                    //                         decoration: BoxDecoration(
                    //                           borderRadius: BorderRadius.only(
                    //                               topLeft: Radius.circular(10),
                    //                               topRight: Radius.circular(10)),
                    //                           image: DecorationImage(
                    //                             fit: BoxFit.cover,
                    //                             image: NetworkImage(
                    //                                 'https://images7.alphacoders.com/598/598722.jpg'),
                    //
                    //                             // image: AssetImage('assets/one.jpg'),
                    //                           ),
                    //                         ),
                    //                       ),
                    //                       Padding(
                    //                         padding: const EdgeInsets.only(
                    //                           top: 10.0,
                    //                         ),
                    //                         child: Text(
                    //                           'Food Name',
                    //                           style: TextStyle(
                    //                             fontSize: 20.0,
                    //                             fontWeight: FontWeight.bold,
                    //                           ),
                    //                         ),
                    //                       ),
                    //                       Padding(
                    //                         padding: const EdgeInsets.all(8.0),
                    //                         child: Row(
                    //                           children: [
                    //                             Icon(
                    //                               Icons.star,
                    //                               color: primary,
                    //                             ),
                    //                             Text(
                    //                               '4.5',
                    //                               style: TextStyle(color: primary),
                    //                             ),
                    //                             Text('(128 Ratings)'),
                    //                             Spacer(),
                    //                             Padding(
                    //                               padding: const EdgeInsets.only(
                    //                                   right: 5.0),
                    //                               child: Text('Cafe Western Food'),
                    //                             ),
                    //                             Text(
                    //                               '\$5',
                    //                               style: TextStyle(color: primary),
                    //                             )
                    //                           ],
                    //                         ),
                    //                       ),
                    //                     ],
                    //                   ),
                    //                 ),
                    //               ],
                    //             );
                    //           })
                    //     ],
                    //   ),
                    // ),
                    for (var i = 0; i < popularList.length; i++) ...{
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(10.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                spreadRadius: 5.0,
                                blurRadius: 5.0,
                              )
                            ]),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 0),
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10)),
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(popularList[i].images!),

                                  // image: AssetImage('assets/one.jpg'),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 10.0,
                              ),
                              child: Text(
                                popularList[i].title!,
                                style: TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: primary,
                                  ),
                                  Text(
                                    popularList[i].stars.toString(),
                                    style: TextStyle(color: primary),
                                  ),
                                  Text(
                                      '(${popularList[i].rating.toString()} Ratings)'),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 5.0),
                                    child: Text('Cafe Western Food'),
                                  ),
                                  Text(
                                    '\$${popularList[i].dolers.toString()}',
                                    style: TextStyle(color: primary),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.0,
                      )
                    },

                    // Container(
                    //   decoration: BoxDecoration(
                    //       color: Colors.grey.shade200,
                    //       borderRadius: BorderRadius.circular(10.0),
                    //       boxShadow: [
                    //         BoxShadow(
                    //             color: Colors.grey.shade300,
                    //             spreadRadius: 5.0,
                    //             blurRadius: 5.0)
                    //       ]),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Container(
                    //         margin: EdgeInsets.only(top: 0),
                    //         height: 200,
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.only(
                    //               topLeft: Radius.circular(10),
                    //               topRight: Radius.circular(10)),
                    //           image: DecorationImage(
                    //             fit: BoxFit.cover,
                    //             image: NetworkImage(
                    //                 'https://images7.alphacoders.com/598/598722.jpg'),
                    //
                    //             // image: AssetImage('assets/one.jpg'),
                    //           ),
                    //         ),
                    //       ),
                    //       Padding(
                    //         padding: const EdgeInsets.only(
                    //           top: 10.0,
                    //         ),
                    //         child: Text(
                    //           'Food Name',
                    //           style: TextStyle(
                    //             fontSize: 20.0,
                    //             fontWeight: FontWeight.bold,
                    //           ),
                    //         ),
                    //       ),
                    //       Padding(
                    //         padding: const EdgeInsets.all(8.0),
                    //         child: Row(
                    //           children: [
                    //             Icon(
                    //               Icons.star,
                    //               color: primary,
                    //             ),
                    //             Text(
                    //               '4.5',
                    //               style: TextStyle(color: primary),
                    //             ),
                    //             Text('(128 Ratings)'),
                    //             Spacer(),
                    //             Padding(
                    //               padding: const EdgeInsets.only(right: 5.0),
                    //               child: Text('Cafe Western Food'),
                    //             ),
                    //             Text(
                    //               '\$5',
                    //               style: TextStyle(color: primary),
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Text('hello')
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

class Category {
  String? images;
  String? title;
  Category(this.images, this.title);
}

List<Category> items = [
  Category('assets/category/burgar.png', 'Burgar'),
  Category('assets/category/cambo.png', 'Cambo'),
  Category('assets/category/chicken.png', 'Chicken'),
  Category('assets/category/fish.png', 'Fish'),
  Category('assets/category/grill.png', 'Grill'),
  Category('assets/category/kfc.png', 'KFC'),
  Category('assets/category/nooduls.png', 'Noduls'),
  Category('assets/category/samosa.png', 'Samosa'),
];

class Populars {
  String? images;
  String? title;
  double? stars;
  double? rating;
  double? dolers;

  Populars({this.images, this.title, this.stars, this.rating, this.dolers});
}

List<Populars> popularList = [
  Populars(
      images: 'https://images6.alphacoders.com/439/thumbbig-439410.webp',
      title: 'Chicken',
      stars: 4.5,
      rating: 150,
      dolers: 10),
  Populars(
      images: 'https://images7.alphacoders.com/598/598722.jpg',
      title: 'Roast Chicken',
      stars: 5,
      rating: 200,
      dolers: 50),
  Populars(
      images: 'https://images6.alphacoders.com/974/thumbbig-974200.webp',
      title: 'Chicken',
      stars: 4.5,
      rating: 150,
      dolers: 10),
  Populars(
      images: 'https://images7.alphacoders.com/120/1208613.jpg',
      title: 'Food Meal',
      stars: 5,
      rating: 190,
      dolers: 10),
  Populars(
      images: 'https://images6.alphacoders.com/974/974200.jpg',
      title: 'Food Barbecue',
      stars: 4,
      rating: 150,
      dolers: 6),
  Populars(
      images: 'https://images7.alphacoders.com/769/thumbbig-769501.webp',
      title: 'Chicken',
      stars: 4.1,
      rating: 110,
      dolers: 9),
  Populars(
      images: 'https://images6.alphacoders.com/773/thumbbig-773372.webp',
      title: 'Chicken',
      stars: 4.9,
      rating: 180,
      dolers: 6),
  Populars(
      images: 'https://images5.alphacoders.com/433/thumbbig-433457.webp',
      title: 'Chicken',
      stars: 3.8,
      rating: 190,
      dolers: 8),
];
