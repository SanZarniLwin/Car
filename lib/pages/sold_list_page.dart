import 'package:car_project/pages/available_car_list_page.dart';
import 'package:flutter/material.dart';

class SoldListPage extends StatefulWidget {
  const SoldListPage({super.key});

  @override
  State<SoldListPage> createState() => _SoldListPageState();
}

class _SoldListPageState extends State<SoldListPage> {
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
                  'Sold Car List',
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
              ],
            ),
            Container(
              child: Table(
                border: TableBorder.all(),
                children: [
                  buildRow(['No', 'License No', 'Brand\n&\nModel', 'Price', 'Name', 'Sold Date', 'Ph No', 'Sold Kilo', 'Profit\nmargin', 'Actions',], isHeader: true),
                  buildRow(['1', '1A-1111', 'Honda CRV', '\$999,999', 'John', '1-15-2024', '09-999-999', '3488km', '31%', 'View',]),
                  buildRow(['2', '1A-1111', 'Honda CRV', '\$600,000', 'George', '4-20-2024', '09-999-999', '2354km', '23%', 'View',]),
                  buildRow(['3', '1A-1111', 'Honda CRV', '\$600,000', 'Sam', '8-25-2025', '09-999-999', '5234km', '52%', 'View',]),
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