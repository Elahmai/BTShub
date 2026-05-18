import 'package:flutter/material.dart';
import 'members.dart';

class MemberDetailPage extends StatelessWidget {
  final Member member;

  const MemberDetailPage({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset(member.bigImagePath, fit: BoxFit.cover),
          ),

          Positioned(
            top: 40,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.black54,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),

          Positioned(
            top: 350,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30),bottom: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 46, 10, 227)),
                  ),
                  SizedBox(height: 10),
                  Text(
                    member.role,
                    style: TextStyle(fontSize: 20, color: const Color.fromARGB(255, 143, 67, 219)),
                  ),
                  SizedBox(height: 20),
                  Text(
                    member.description,
                    style: TextStyle(fontSize: 16,
                    fontFamily: 'Pacifico-Regular',
                  color: const Color.fromARGB(255, 31, 31, 31)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
