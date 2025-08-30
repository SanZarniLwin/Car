import 'package:car_project/pages/available_car_list_page.dart';
import 'package:flutter/material.dart';

class AddNewCarPage extends StatefulWidget {
  const AddNewCarPage({super.key});

  @override
  State<AddNewCarPage> createState() => _AddNewCarPageState();
}

class _AddNewCarPageState extends State<AddNewCarPage> {
  String? menuItem = 'e1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.teal.shade200,
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context, MaterialPageRoute(
                    builder: (context) {
                      return AvailableCarListPage();
                    },
                  )
                );
              },
              child: Container(
                height: 25,
                width: 164,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/back.png'),
                    Text(
                      'Back to List',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20
                      ),
                    )
                  ],
                ),
              ),
            ),
            Container(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      'Add New Car',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      'Fill in the car details below',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(200, 20, 200, 30),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Car information',
                          style: TextStyle(
                          color: Colors.white,
                          fontSize: 24
                        ),
                      ),
                      Text('')
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'License No',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'e.g 1A-1111',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            'Gear',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                        width: 200,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.black
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: DropdownButton(
                          value: menuItem,
                          items: [
                            DropdownMenuItem(
                              value: 'e1',
                              child: Text('Automatic'),
                            ),
                            DropdownMenuItem(
                              value: 'e2',
                              child: Text('Manual'),
                            ),
                          ], 
                          onChanged: (String? value) {
                            setState(() {
                              menuItem = value;
                            });
                          },
                        ),
                      ),
                        ],
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Brand & Model',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'e.g Honda',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            'Price',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: '0',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Color',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'white',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            'Engine Power',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'e.g 2.0L',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'License No',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'e.g 1A-1111',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            'Gear',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 200,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: DropdownButton(
                              value: menuItem,
                              items: [
                                DropdownMenuItem(
                                  value: 'e1',
                                  child: Text('FWD'),
                                ),
                                DropdownMenuItem(
                                  value: 'e2',
                                  child: Text('RWD'),
                                ),
                                DropdownMenuItem(
                                  value: 'e2',
                                  child: Text('AWD'),
                                ),
                              ], 
                              onChanged: (String? value) {
                                setState(() {
                                  menuItem = value;
                                });
                              },
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Finance Fee',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),
                          ),
                          Container(
                            width: 291,
                            height: 38,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: '0',
                                border: OutlineInputBorder()
                              ),
                            ),
                          )
                        ],
                      ),
                      Text('')
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Container(
                height: 51,
                width: 85,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: LinearGradient(colors: [
                    Color.fromRGBO(124, 0, 0, 1),
                    Color.fromRGBO(69, 10, 10, 1)
                  ])
                ),
                alignment: Alignment.center,
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}