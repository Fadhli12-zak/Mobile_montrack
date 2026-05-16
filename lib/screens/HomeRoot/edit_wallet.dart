import 'package:flutter/material.dart';
import 'package:shopivia/utils/app_colors.dart';

class EditWallet extends StatefulWidget {
  const EditWallet({super.key});
  @override
  State<StatefulWidget> createState() {
    return _EditWalletState();
  }
}

class _EditWalletState extends State<EditWallet> {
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
          "Edit Wallet",
          style: TextStyle(color: AppColors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15, top: 15),
                child: Text("Wallet Name"),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 8, 15, 8),
                child: TextFormField(
                  decoration: InputDecoration(
                      label: const Text(
                        "Wallet name",
                      ),
                      hintText: "Ex: Main Wallet",
                      hintStyle: const TextStyle(
                          color: AppColors.firstGrey,
                          fontWeight: FontWeight.w300),
                      filled: true,
                      fillColor: AppColors.secondLightBlue,
                      enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide.none),
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8))),
                  cursorColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
