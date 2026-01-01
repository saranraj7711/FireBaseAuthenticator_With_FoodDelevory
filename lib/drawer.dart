import 'package:flutter/material.dart';
import 'package:food/colors.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.blue,
          primary,
        ], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Material(
        color: Colors.transparent,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.transparent),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(
                      'https://w7.pngwing.com/pngs/498/98/png-transparent-businessperson-graphy-getty-s-i-businessman-people-public-relations-color-thumbnail.png'),
                ),
                accountName: Text(
                  'Saranraj',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
                ),
                accountEmail: Text('saranrajcr777@gmail.com')),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.border_color,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Orders',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.bookmark,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Address',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.notifications_active,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Notification',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.help,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Help',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.account_box_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'About',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.star_rate_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Rate Us',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 8.0, bottom: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10.0)),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.logout,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Loge Out',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
