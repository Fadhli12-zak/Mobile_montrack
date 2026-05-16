        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         const Text(
        //           "Summary",
        //           style: TextStyle(
        //               color: Color(0xFF3C3C3C),
        //               fontWeight: FontWeight.bold,
        //               fontSize: 17),
        //         ),
        //         Row(
        //           children: [
        //             DropdownButtonHideUnderline(
        //                 child: DropdownButton(
        //               alignment: const Alignment(0, 0),
        //               icon: const Icon(Icons.keyboard_arrow_down),
        //               value: _selectedTimeFilter,
        //               items: _timesOption.map((String option) {
        //                 return DropdownMenuItem(
        //                   child: Text(option),
        //                   value: option,
        //                 );
        //               }).toList(),
        //               onChanged: (String? newValue) {
        //                 if (newValue != null) {
        //                   setState(() {
        //                     _selectedTimeFilter = newValue;
        //                   });
        //                 }
        //               },
        //             ))
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: const EdgeInsets.fromLTRB(23, 0, 0, 15),
        //     child: Row(
        //       children: [
        //         Row(
        //           children: [
        //             InkWell(
        //               onTap: () => Navigator.push(
        //                   context,
        //                   MaterialPageRoute(
        //                       builder: (context) => const Income())),
        //               child: Padding(
        //                 padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
        //                 child: Container(
        //                   width: 172,
        //                   height: 136,
        //                   child: Column(
        //                     crossAxisAlignment: CrossAxisAlignment.start,
        //                     children: [
        //                       Padding(
        //                         padding:
        //                             const EdgeInsets.fromLTRB(18, 20, 0, 0),
        //                         child: Image.asset(
        //                           "assets/icon/icon_component/money_emoji.png",
        //                           height: 40,
        //                         ),
        //                       ),
        //                       Padding(
        //                         padding:
        //                             const EdgeInsets.fromLTRB(18, 10, 0, 0),
        //                         child: Row(
        //                           children: [
        //                             Image.asset(
        //                               "assets/icon/icon_component/green_triangle.png",
        //                               height: 14,
        //                             ),
        //                             Container(
        //                               padding: const EdgeInsets.only(
        //                                   left: 8, top: 2),
        //                               child: const Text(
        //                                 "Income",
        //                                 style: TextStyle(fontSize: 16),
        //                               ),
        //                             ),
        //                           ],
        //                         ),
        //                       ),
        //                       const Padding(
        //                         padding: EdgeInsets.fromLTRB(18, 5, 0, 0),
        //                         child: Text(
        //                           "IDR 0",
        //                           style: TextStyle(
        //                               fontSize: 16,
        //                               fontWeight: FontWeight.bold),
        //                         ),
        //                       )
        //                     ],
        //                   ),
        //                   decoration: BoxDecoration(
        //                       color: Colors.white,
        //                       borderRadius: BorderRadius.circular(12),
        //                       boxShadow: [
        //                         BoxShadow(
        //                             color: Colors.grey.withAlpha(48),
        //                             spreadRadius: 2,
        //                             blurRadius: 6,
        //                             offset: const Offset(0, 4))
        //                       ]),
        //                 ),
        //               ),
        //             ),
        //             InkWell(
        //               onTap: () => Navigator.push(
        //                   context,
        //                   MaterialPageRoute(
        //                       builder: (context) => const Expenses())),
        //               child: Container(
        //                 width: 172,
        //                 height: 136,
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     Padding(
        //                       padding: const EdgeInsets.fromLTRB(18, 20, 0, 0),
        //                       child: Image.asset(
        //                         "assets/icon/icon_component/money.png",
        //                         height: 40,
        //                       ),
        //                     ),
        //                     Padding(
        //                       padding: const EdgeInsets.fromLTRB(18, 10, 0, 0),
        //                       child: Row(
        //                         children: [
        //                           Image.asset(
        //                             "assets/icon/icon_component/red_triangle.png",
        //                             height: 14,
        //                           ),
        //                           Container(
        //                             padding:
        //                                 const EdgeInsets.only(left: 8, top: 2),
        //                             child: const Text(
        //                               "Expense",
        //                               style: TextStyle(fontSize: 16),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     const Padding(
        //                       padding: EdgeInsets.fromLTRB(18, 5, 0, 0),
        //                       child: Text(
        //                         "IDR 0",
        //                         style: TextStyle(
        //                             fontSize: 16, fontWeight: FontWeight.bold),
        //                       ),
        //                     )
        //                   ],
        //                 ),
        //                 decoration: BoxDecoration(
        //                     color: Colors.white,
        //                     borderRadius: BorderRadius.circular(12),
        //                     boxShadow: [
        //                       BoxShadow(
        //                           color: Colors.grey.withAlpha(48),
        //                           spreadRadius: 2,
        //                           blurRadius: 6,
        //                           offset: const Offset(0, 4))
        //                     ]),
        //               ),
        //             )
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: const EdgeInsets.fromLTRB(23, 0, 20, 10),
        //     child: Row(
        //       children: [
        //         Row(
        //           children: [
        //             Padding(
        //               padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
        //               child: Container(
        //                 width: 172,
        //                 height: 136,
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     Padding(
        //                       padding: const EdgeInsets.fromLTRB(18, 20, 0, 0),
        //                       child: Image.asset(
        //                         "assets/icon/icon_component/bag.png",
        //                         height: 40,
        //                       ),
        //                     ),
        //                     const Padding(
        //                       padding: EdgeInsets.fromLTRB(18, 10, 0, 0),
        //                       child: Row(
        //                         children: [
        //                           Text(
        //                             "Pckets",
        //                             style: TextStyle(fontSize: 16),
        //                           ),
        //                         ],
        //                       ),
        //                     ),
        //                     const Padding(
        //                       padding: EdgeInsets.fromLTRB(18, 5, 0, 0),
        //                       child: Text(
        //                         "0 Pockets",
        //                         style: TextStyle(
        //                             fontSize: 16, fontWeight: FontWeight.bold),
        //                       ),
        //                     )
        //                   ],
        //                 ),
        //                 decoration: BoxDecoration(
        //                     color: Colors.white,
        //                     borderRadius: BorderRadius.circular(12),
        //                     boxShadow: [
        //                       BoxShadow(
        //                           color: Colors.grey.withAlpha(48),
        //                           spreadRadius: 2,
        //                           blurRadius: 6,
        //                           offset: const Offset(0, 4))
        //                     ]),
        //               ),
        //             ),
        //             Container(
        //               width: 172,
        //               height: 136,
        //               child: Column(
        //                 crossAxisAlignment: CrossAxisAlignment.start,
        //                 children: [
        //                   Padding(
        //                     padding: const EdgeInsets.fromLTRB(18, 20, 0, 0),
        //                     child: Image.asset(
        //                       "assets/icon/icon_component/pin.png",
        //                       height: 40,
        //                     ),
        //                   ),
        //                   const Padding(
        //                     padding: EdgeInsets.fromLTRB(18, 10, 0, 0),
        //                     child: Row(
        //                       children: [
        //                         Text(
        //                           "Goals",
        //                           style: TextStyle(fontSize: 16),
        //                         ),
        //                       ],
        //                     ),
        //                   ),
        //                   const Padding(
        //                     padding: EdgeInsets.fromLTRB(18, 5, 0, 0),
        //                     child: Text(
        //                       "0 Goals",
        //                       style: TextStyle(
        //                           fontSize: 16, fontWeight: FontWeight.bold),
        //                     ),
        //                   )
        //                 ],
        //               ),
        //               decoration: BoxDecoration(
        //                   color: Colors.white,
        //                   borderRadius: BorderRadius.circular(12),
        //                   boxShadow: [
        //                     BoxShadow(
        //                         color: Colors.grey.withAlpha(48),
        //                         spreadRadius: 2,
        //                         blurRadius: 6,
        //                         offset: const Offset(0, 4))
        //                   ]),
        //             )
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),