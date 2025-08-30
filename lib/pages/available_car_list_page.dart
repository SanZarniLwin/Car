import 'package:car_project/pages/add_new_car_page.dart';
import 'package:car_project/pages/sold_list_page.dart';
import 'package:flutter/material.dart';

class AvailableCarListPage extends StatefulWidget {
  const AvailableCarListPage({super.key});

  @override
  State<AvailableCarListPage> createState() => _AvailableCarListPageState();
}

class _AvailableCarListPageState extends State<AvailableCarListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(5, 15, 5, 9),
        color: Colors.teal,
        child: Column(
          spacing: 15,
          children: [
            Row(
              children: [
                Text(
                  'Available Car List',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context, MaterialPageRoute(
                            builder: (context) {
                              return AvailableCarListPage();
                            },
                          )
                        );
                      }, 
                      child: Text(
                        'Car List',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                        ),
                      )
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context, MaterialPageRoute(
                            builder: (context) {
                              return SoldListPage();
                            },
                          )
                        );
                      }, 
                      child: Text(
                        'Sold List',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                        ),
                      )
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context, MaterialPageRoute(
                        builder: (context) {
                          return AddNewCarPage();
                        },
                      )
                    );
                  },
                  child: Container(
                    height: 45,
                    width: 154,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color.fromRGBO(163, 22, 33, 1)
                    ),
                    child: Text(
                      'Add New Car',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white
                      ),
                    ),
                  ),
                )
              ],
            ),
            Container(
              child: Table(
                border: TableBorder.all(),
                children: [
                  buildRow(['No', 'License No', 'Brand\n&\nModel', 'Year', 'Engine', 'Color', 'WD', 'Gear', 'Price', 'Actions',], isHeader: true),
                  buildRow(['1', '1A-1111', 'Honda CRV', '2011', '2.0', 'White', 'AWD', 'Automatic', '\$999,999', 'View',]),
                  buildRow(['2', '1A-1111', 'Honda CRV', '2011', '2.0', 'White', 'AWD', 'Automatic', '\$600,000', 'View',]),
                  buildRow(['3', '1A-1111', 'Honda CRV', '2011', '2.0', 'White', 'AWD', 'Automatic', '\$600,000', 'View',]),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  TableRow buildRow(List<String> cells, {bool isHeader = false}) => TableRow(
        children: cells.map((cell) {
          final style = TextStyle(
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
            fontSize: 18,
            color: Colors.white
          );

          return Padding(
            padding: const EdgeInsets.all(12),
            child: Center(child: Text(cell, style: TextStyle(color: Colors.white),),),
          );
        }).toList(),
      );
}