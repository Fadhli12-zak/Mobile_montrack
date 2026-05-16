// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:shopivia/utils/app_colors.dart';

class Income extends StatefulWidget {
  const Income({super.key});
  @override
  State<StatefulWidget> createState() {
    return _IncomeState();
  }
}

class _IncomeState extends State<Income> {
  String _selectedTimeFilter = "This Month";
  final List<String> _timesOption = [
    "This Week",
    "This Month",
    "Last Month",
    "This Year",
  ];
  final List<Map<String, dynamic>> _transactionData = [
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
    {"source": "Freelance", "Date": DateTime(2025, 10, 1), "amount": 5000000},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.keyboard_arrow_left,
            color: AppColors.white,
            size: 30,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: <Color>[Color(0xFF3077E3), Color(0xF05A96E3)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter)),
        ),
        title: const Text(
          "Income",
          style: TextStyle(color: AppColors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Summary",
                  style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    DropdownButtonHideUnderline(
                      child: DropdownButton(
                          autofocus: true,
                          isDense: true,
                          style: const TextStyle(
                              color: Color.fromARGB(255, 51, 51, 51),
                              fontWeight: FontWeight.w400,
                              fontSize: 16),
                          value: _selectedTimeFilter,
                          icon: const Icon(Icons.keyboard_arrow_down),
                          items: _timesOption.map((String option) {
                            return DropdownMenuItem<String>(
                              value: option,
                              child: Text(option),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                _selectedTimeFilter = newValue;
                              });
                            }
                          }),
                    )
                  ],
                )
              ],
            ),
            _ListItem()
          ],
        ),
      ),
    );
  }

  Widget _ListItem() {
    return Expanded(
      child: ListView.builder(
          itemCount: _transactionData.length,
          itemBuilder: (context, index) {
            final item = _transactionData[index];
            String rawDate = item["Date"].toString();
            String cleanDate = rawDate.split(' ').first;
            return Container(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              height: 100,
              decoration: BoxDecoration(
                  color: AppColors.thirdLightBlue,
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item["source"],
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 30),
                        child: Row(
                          children: [
                            const Text(
                              "+ IDR ",
                              style: TextStyle(
                                  color: AppColors.secondaryGreen,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            Text(item["amount"].toString(),
                                style: const TextStyle(
                                    color: AppColors.secondaryGreen,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Text(
                          cleanDate,
                          style: const TextStyle(
                              fontSize: 16, color: AppColors.firstGrey),
                        ),
                        const SizedBox()
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
