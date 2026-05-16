import 'package:flutter/material.dart';
import 'package:shopivia/screens/HomeRoot/edit_wallet.dart';
import 'package:shopivia/utils/app_colors.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});
  @override
  State<StatefulWidget> createState() {
    return _WalletState();
  }
}

class _WalletState extends State<Wallet> {
  final List<Map<String, dynamic>> _walletList = [
    {
      "Wallet Name": "Main Wallet",
      "Amount": "IDR 5.000.000",
      "Description": "This Wallet is currently used"
    },
    {
      "Wallet Name": "Main Wallet",
      "Amount": "IDR 5.000.000",
      "Description": ""
    },
    {
      "Wallet Name": "Main Wallet",
      "Amount": "IDR 5.000.000",
      "Description": ""
    },
    {"Wallet Name": "Main Wallet", "Amount": "IDR 5.000.000", "Description": ""}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        titleSpacing: 0,
        title: const Text(
          "Wallet",
          style: TextStyle(color: AppColors.white),
        ),
        leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.keyboard_arrow_left,
              color: AppColors.white,
            )),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: <Color>[Color(0xFF3077E3), Color(0xF05A96E3)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter)),
        ),
      ),
      body: ListView.builder(
        itemCount: _walletList.length,
        itemBuilder: (context, index) {
          final items = _walletList[index];
          bool isUsed = false;
          if (index == 0) {
            isUsed = true;
          }
          return Container(
            padding: const EdgeInsets.fromLTRB(15, 5, 15, 15),
            margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            decoration: BoxDecoration(
                color: isUsed ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                      color: AppColors.firstGrey,
                      blurRadius: 0.1,
                      spreadRadius: 0.1)
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      items["Wallet Name"],
                      style: TextStyle(
                          color: isUsed ? AppColors.white : AppColors.firstGrey,
                          fontSize: 16),
                    ),
                    PopupMenuButton<String>(
                      color: AppColors.white,
                      icon: Icon(
                        Icons.more_vert,
                        color: isUsed ? AppColors.white : AppColors.firstBlack,
                      ),
                      constraints:
                          const BoxConstraints(maxWidth: 140, maxHeight: 155),
                      onSelected: (value) {
                        if (value == "edit") {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const EditWallet()));
                        } else if (value == "delete") {
                          print("Deleted");
                        } else if (value == "use") {
                          print("used");
                        }
                      },
                      itemBuilder: (context) => <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                            value: "edit", child: Center(child: Text("Edit"))),
                        const PopupMenuDivider(
                          height: 0.1,
                        ),
                        isUsed
                            ? const PopupMenuDivider(
                                height: 0,
                              )
                            : const PopupMenuItem<String>(
                                value: "use",
                                child: Center(child: Text("Use this Wallet"))),
                        const PopupMenuDivider(
                          height: 0.1,
                        ),
                        const PopupMenuItem<String>(
                            value: "delete",
                            child: Center(
                              child: Text(
                                "Delete",
                                style: TextStyle(color: AppColors.secondaryRed),
                              ),
                            ))
                      ],
                    )
                  ],
                ),
                Text(
                  items["Amount"],
                  style: TextStyle(
                      color: isUsed ? AppColors.white : AppColors.firstBlack,
                      fontSize: 32,
                      fontWeight: FontWeight.w700),
                ),
                isUsed
                    ? Row(
                        children: [
                          Text(
                            items["Description"],
                            style: const TextStyle(color: AppColors.white),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 5),
                            child: Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.white,
                            ),
                          )
                        ],
                      )
                    : const SizedBox()
              ],
            ),
          );
        },
      ),
      floatingActionButton: const FloatingActionButton(
        onPressed: null,
        shape: CircleBorder(),
        backgroundColor: AppColors.lightBlue,
        child: Icon(
          Icons.add,
          color: AppColors.white,
        ),
      ),
    );
  }
}
