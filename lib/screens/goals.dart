import 'package:flutter/material.dart';
import 'package:shopivia/utils/app_colors.dart';

class Goals extends StatefulWidget {
  const Goals({super.key});
  @override
  State<StatefulWidget> createState() {
    return _GoalsState();
  }
}

class _GoalsState extends State<Goals> {
  List<Map<String, dynamic>> dbItems = [
    {
      "goalsName": "Buy Jacket",
      "Brand": "Jaket Kulit asli garud",
      "amount": "IDR 500000",
      "Description": "jacket from the alligator skin"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const Text(
            "Goals",
            style: TextStyle(color: AppColors.white, fontSize: 18),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: <Color>[Color(0xFF3077E3), Color(0xFF5A96E3)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter)),
          ),
        ),
        body: dbItems.isEmpty ? _buildEmptyState() : _buildFilledState(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          shape: const CircleBorder(),
          backgroundColor: const Color(0xFF3077E3),
          child: const Icon(
            Icons.add,
            color: Color(0xFFFFFFFF),
          ),
        ));
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/icon/icon_component/file_icon.png",
            height: 80,
          ),
          Container(
            padding: const EdgeInsets.only(top: 20),
            child: const Text(
              "No goals yet for now, please click the '+' to create a new goal.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.secondGrey,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFilledState() {
    return ListView.builder(
        itemCount: dbItems.length,
        itemBuilder: (context, index) {
          final item = dbItems[index];
          return Container(
            width: 371,
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 15),
            height: 170,
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.withAlpha(48),
                      spreadRadius: 2,
                      blurRadius: 5)
                ],
                color: const Color(0xffffffff),
                borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.fromLTRB(20, 20, 20, 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item["goalsName"]),
                    const Icon(Icons.more_vert)
                  ],
                ),
                Text(
                  item["Brand"],
                  style: const TextStyle(
                      fontSize: 10, fontWeight: FontWeight.w200),
                ),
                Text(
                  item["amount"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                // const LinearProgressIndicator(
                //   color: Color(0xFF3077E3),
                //   backgroundColor: Color(0xFFEDEDED),
                // ),
                Text(item["Description"])
              ],
            ),
          );
        });
  }
}
