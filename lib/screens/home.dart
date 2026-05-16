// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:shopivia/screens/HomeRoot/expenses.dart';
import 'package:shopivia/screens/HomeRoot/income.dart';
import 'package:shopivia/screens/HomeRoot/wallet.dart';
import 'package:shopivia/screens/budgeting.dart';
import 'package:shopivia/screens/goals.dart';
import 'package:shopivia/screens/profile.dart';
import 'package:shopivia/utils/app_colors.dart';

class HomeScreeen extends StatefulWidget {
  const HomeScreeen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreeenState();
  }
}

class _HomeScreeenState extends State<HomeScreeen> {
  String _selectedTimeFilter = "This Month";
  double _turns = 0.0;
  bool _amountStatus = false;
  final List<String> _timesOption = [
    "This Week",
    "This Month",
    "Last Month",
    "This Year",
  ];
  void _changeRotate() {
    setState(() {
      _turns += 0.5;
      _amountStatus = !_amountStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(slivers: <Widget>[
        SliverAppBar(
          pinned: false,
          snap: false,
          floating: true,
          elevation: 20,
          backgroundColor: AppColors.white,
          expandedHeight: 200,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      colors: <Color>[Color(0xFF3077E3), Color(0xFF5A96E3)],
                      end: Alignment.bottomCenter)),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 20, top: 60, bottom: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 5),
                                  child:
                                      Image.asset("assets/icon/app_icon.png"),
                                ),
                                const Text(
                                  "TrackMon",
                                  style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFFFFF)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.notifications_none_sharp,
                                  color: Color(0xFFFFFFFF),
                                  size: 30,
                                ),
                                InkWell(
                                  onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const Profile())),
                                  child: const CircleAvatar(
                                    radius: 20,
                                    backgroundImage: NetworkImage(
                                        "https://i.pravatar.cc/150?img=12"),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: <Widget>[
                                    InkWell(
                                      onTap: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const Wallet(),
                                          )),
                                      child: const Text(
                                        "Main Wallet",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFFFFFFFF)),
                                      ),
                                    ),
                                    IconButton(
                                        icon: AnimatedRotation(
                                          turns: _turns,
                                          duration:
                                              const Duration(milliseconds: 500),
                                          child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            size: 20,
                                            color: Color(0xFFFFFFFF),
                                          ),
                                        ),
                                        onPressed: _changeRotate)
                                  ],
                                ),
                                _amountStatus
                                    ? _isActiveAmount()
                                    : _isHidinAmount()
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Summary",
                  style: TextStyle(
                      color: Color(0xFF3C3C3C),
                      fontWeight: FontWeight.bold,
                      fontSize: 17),
                ),
                Row(
                  children: [
                    DropdownButtonHideUnderline(
                        child: DropdownButton(
                      alignment: const Alignment(0, 0),
                      icon: const Icon(Icons.keyboard_arrow_down),
                      value: _selectedTimeFilter,
                      items: _timesOption.map((String option) {
                        return DropdownMenuItem(
                          child: Text(option),
                          value: option,
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            _selectedTimeFilter = newValue;
                          });
                        }
                      },
                    ))
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(25, 0, 25, 20),
            sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    mainAxisExtent: 136),
                delegate: SliverChildListDelegate([
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Income()));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          // ignore: prefer_const_literals_to_create_immutables
                          boxShadow: [
                            // ignore: prefer_const_constructors
                            const BoxShadow(
                              color: AppColors.secondGrey,
                              spreadRadius: 0.1,
                              blurRadius: 13,
                            )
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 20,
                          top: 23,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/icon/icon_component/money_emoji.png",
                              height: 38,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icon/icon_component/green_triangle.png",
                                    height: 12,
                                  ),
                                  Container(
                                    padding:
                                        const EdgeInsets.only(left: 7, top: 2),
                                    child: const Text(
                                      "Income",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 2),
                              child: const Text(
                                "IDR 0",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Expenses()));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          // ignore: prefer_const_literals_to_create_immutables
                          boxShadow: [
                            // ignore: prefer_const_constructors
                            const BoxShadow(
                              color: AppColors.secondGrey,
                              spreadRadius: 0.1,
                              blurRadius: 13,
                            )
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, top: 23),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/icon/icon_component/money.png",
                              height: 38,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icon/icon_component/red_triangle.png",
                                    height: 12,
                                  ),
                                  Container(
                                    padding:
                                        const EdgeInsets.only(left: 7, top: 2),
                                    child: const Text(
                                      "Expenses",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 2),
                              child: const Text(
                                "IDR 0",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Budgeting()));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          // ignore: prefer_const_literals_to_create_immutables
                          boxShadow: [
                            // ignore: prefer_const_constructors
                            const BoxShadow(
                              color: AppColors.secondGrey,
                              spreadRadius: 0.1,
                              blurRadius: 13,
                            )
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, top: 23),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/icon/icon_component/bag.png",
                              height: 38,
                            ),
                            const Padding(
                              padding: EdgeInsets.only(top: 10),
                              child: Text(
                                "Pockets",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 2),
                              child: const Text(
                                "0 Pockets",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Goals()));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          // ignore: prefer_const_literals_to_create_immutables
                          boxShadow: [
                            // ignore: prefer_const_constructors
                            const BoxShadow(
                              color: AppColors.secondGrey,
                              spreadRadius: 0.1,
                              blurRadius: 13,
                            )
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, top: 23),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/icon/icon_component/pin.png",
                              height: 38,
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 10),
                              child: const Text(
                                "Goals",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 2),
                              child: const Text(
                                "0 Goals",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]))),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(23, 5, 20, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Transaction",
                  style: TextStyle(
                      color: Color(0xFF3C3C3C),
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Text(
                      "All",
                      style: TextStyle(fontSize: 17),
                    ),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                )
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(23, 5, 20, 10),
            height: 90,
            width: 100,
            child: const Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(15, 5, 0, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Ayam Bakar",
                        style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF3C3C3C),
                            fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(0, 20, 20, 0),
                        child: Text(
                          "- IDR 40.000",
                          style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFF45454),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                  child: Row(
                    children: [
                      Text(
                        "17/04/2026",
                        style:
                            TextStyle(fontSize: 16, color: Color(0xFFABA4A4)),
                      )
                    ],
                  ),
                )
              ],
            ),
            decoration: BoxDecoration(
                color: const Color(0xFFE5F0FF),
                borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {},
        backgroundColor: const Color(0xFF3077E3),
        child: const Icon(
          Icons.add,
          color: Color(0xFFFFFFFF),
        ),
      ),
    );
  }

  Widget _isActiveAmount() {
    return const Text(
      "IDR 0",
      style: TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.white),
    );
  }

  Widget _isHidinAmount() {
    return const Text(
      "*********",
      style: TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.white),
    );
  }
}
