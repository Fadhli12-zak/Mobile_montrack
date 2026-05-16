import 'package:flutter/material.dart';

class Budgeting extends StatefulWidget {
  const Budgeting({super.key});
  @override
  State<StatefulWidget> createState() {
    return _BudgetingState();
  }
}

class _BudgetingState extends State<Budgeting> {
  List<Map<String, dynamic>> dbItem = [
    {
      "Emoticon": "😭",
      "expenses": "Food",
      "amount": 100000,
      "amountRemains": "IDR 1.000.000 of IDR 1.500.000 used",
      "description": "Money For drinks, Food, and snack",
    },
    {
      "Emoticon": "😭",
      "expenses": "Food",
      "amount": 100000,
      "amountRemains": "IDR 1.000.000 of IDR 1.500.000 used",
      "description": "Money For drinks, Food, and snack",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        appBar: AppBar(
          title: const Text(
            "Budgeting",
            style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 20),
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
          itemCount: dbItem.length,
          itemBuilder: (context, index) {
            final item = dbItem[index];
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
                          Text(item["Emoticon"]),
                          const Icon(Icons.more_vert)
                        ],
                      ),
                      Text(
                        item["expenses"],
                        style: const TextStyle(
                            fontSize: 10, fontWeight: FontWeight.w200),
                      ),
                      Text(
                        item["amount"].toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // const LinearProgressIndicator(
                      //   color: Color(0xFF3077E3),
                      //   backgroundColor: Color(0xFFEDEDED),
                      // ),
                      Text(item["description"]),
                      Text(item["amountRemains"])
                    ]));
          },
        ));
  }
}
