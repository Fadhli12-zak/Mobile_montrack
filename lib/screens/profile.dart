import "package:flutter/material.dart";
import "package:shopivia/utils/app_colors.dart";

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final List<Map<String, dynamic>> _itemContents = [{}];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(color: AppColors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: <Color>[Color(0xFF3077E3), Color(0xFF5A96E3)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter)),
        ),
      ),
      body: ListView.builder(
        itemCount: 1,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(15, 25, 15, 25),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.primary, width: 2.0),
                          image: const DecorationImage(
                              image: NetworkImage(
                                  "https://i.pravatar.cc/150?img=12"),
                              fit: BoxFit.cover)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Asep Kyun",
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.w500),
                          ),
                          const Text("AsepTamvan@gmail.com"),
                          TextButton(
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact),
                              onPressed: () {},
                              child: const Text(
                                "Edit Profile",
                                style: TextStyle(color: AppColors.primary),
                              ))
                        ],
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 20, bottom: 20),
                  child: Column(
                    children: [
                      Text(
                        "“A budget is telling your money where to go instead of wondering where it went.”",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  thickness: 1.2,
                  color: AppColors.thirdGrey,
                ),
                InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.only(top: 0, bottom: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Language",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        Icon(Icons.keyboard_arrow_right)
                      ],
                    ),
                  ),
                ),
                const Divider(
                  thickness: 1.2,
                  color: AppColors.thirdGrey,
                ),
                InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.only(top: 0, bottom: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("About Us",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        Icon(Icons.keyboard_arrow_right)
                      ],
                    ),
                  ),
                ),
                const Divider(
                  thickness: 1.2,
                  color: AppColors.thirdGrey,
                ),
                InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.only(top: 0, bottom: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Help Center",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        Icon(Icons.keyboard_arrow_right)
                      ],
                    ),
                  ),
                ),
                const Divider(
                  thickness: 1.2,
                  color: AppColors.thirdGrey,
                ),
                InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.only(top: 0, bottom: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Logout",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        Icon(Icons.keyboard_arrow_right)
                      ],
                    ),
                  ),
                ),
                const Divider(
                  thickness: 1.2,
                  color: AppColors.thirdGrey,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
