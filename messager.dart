import 'package:flutter/material.dart';
import 'package:flutter_application_1/basic_module/messagerModel.dart';
import 'package:intl/intl.dart';

class Messager extends StatefulWidget {
  const Messager({super.key});

  @override
  State<Messager> createState() => _WingpageState();
}

class _WingpageState extends State<Messager> {
  @override
  TimeOfDay _takeTime = TimeOfDay.now();
  int currentIndex = 1;
  bool isseleced = false;
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('messenger', style: TextStyle(fontSize: 30)),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.note_alt_outlined)),
          IconButton(onPressed: () {}, icon: Icon(Icons.facebook)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTextform(),
            SizedBox(height: 10),
            _buildHoriline(),
            SizedBox(height: 15),
            _buildBody(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBtsNavigationBar(),
    );
  }

  Widget _buildTextform() {
    return Align(
      alignment: AlignmentGeometry.center,
      child: Padding(
        padding: EdgeInsetsGeometry.all(8),
        child: Card(
          child: TextFormField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(20),
              ),
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              label: Text('Search', style: TextStyle(color: Colors.grey)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHoriline() {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: pic.length,
        itemBuilder: (context, index) {
          Messagermodel item = pic[index];
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
            child: Column(
              children: [
                Stack(
                  alignment: AlignmentGeometry.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(item.img),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Text(item.name),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody() {
    return SizedBox(
      height: 500,
      child: ListView.builder(
        itemCount: pic1.length,
        itemBuilder: (context, index) {
          Messagermodel item = pic1[index];
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 2),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(item.img),
                radius: 30,
              ),
              title: Text(item.name),
              subtitle: Text(item.you),
              trailing: Text(_takeTime.format(context)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBtsNavigationBar() {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (value) {
        currentIndex = value;
      },
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'Charts'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Pepole'),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Notification',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
      ],
    );
  }
}
