import 'package:car_project/pages/admin_login_page.dart';
import 'package:flutter/material.dart';

class LoginChoosePage extends StatefulWidget {
  const LoginChoosePage({super.key});

  @override
  State<LoginChoosePage> createState() => _LoginChoosePageState();
}

class _LoginChoosePageState extends State<LoginChoosePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(100, 100, 100, 100),
        alignment: Alignment.center,
        color: Colors.teal,
        child: Column(
          children: [
            Text(
              'Welcome to',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
            ),
            SizedBox(height: 15,),
            Text(
              'BKK KAUNG PYAE Dashboard',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
            ),
            SizedBox(height: 70,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 100,),
                GestureDetector(
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        height: 127,
                        width: 127,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: LinearGradient(colors: [
                            Color.fromRGBO(147, 3, 3, 1),
                            Color.fromARGB(45, 1, 1, 1)
                         ]) 
                        ),
                        child: Image.asset('assets/images/staff.png'),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        'Staff',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                        ),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context, MaterialPageRoute(
                        builder: (context) {
                          return AdminLoginPage();
                        },
                      )
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 127,
                        width: 127,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: LinearGradient(colors: [
                            Color.fromRGBO(147, 3, 3, 1),
                            Color.fromARGB(45, 1, 1, 1)
                         ]) 
                        ),
                        child: Image.asset('assets/images/admin.png'),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        'Admin',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 100,),
              ],
            )
          ],
        ),
      ),
    );
  }
}