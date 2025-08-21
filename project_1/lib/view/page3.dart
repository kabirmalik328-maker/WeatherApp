import 'package:flutter/material.dart';
import 'package:project_1/controller/provider/page2_provider.dart';
import 'package:project_1/controller/provider/page3_provider.dart';
// import 'package:project_1/view/page2.dart';
import 'package:provider/provider.dart';

class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

class _Page3State extends State<Page3> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: () {
          var provider = context.read<Page3Provider>();
          provider.addname();
        },
        child: Icon(Icons.add, size: 30, color: Colors.grey),
      ),
      backgroundColor: Color(0xFFf8f7fc),
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(top: size.height * 0.02),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: size.width * 0.20),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, size: 30),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    Text(
                      'Chose a City',
                      style: TextStyle(
                        color: Color(0xFF42429C),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        fontFamily: 'regular',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: size.height * 0.03,
              left: size.width * 0.03,
              right: size.width * 0.03,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Builder(
                    builder: (context) {
                      var provider = context.watch<Page3Provider>();

                      return TextField(
                        controller: provider.controller,
                        decoration: InputDecoration(
                          labelText: 'Enter your City...',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          suffix: CircleAvatar(
                            backgroundColor: Color(0xFF42429C),
                            child: InkWell(
                              onTap: () {
                                var p = context.read<Page2Provider>();
                                p.getCityWeather(provider.controller.text,context);
                                Navigator.pop(context);
                              },
                              child: Icon(Icons.search, color: Colors.white),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: size.width * 0.04,
              top: size.height * 0.04,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'My Cities',
                  style: TextStyle(
                    fontFamily: 'regular',
                    color: Color(0xFF42429C),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    right: size.width * 0.04,
                    // top: size.height * 0.04,
                  ),
                  child: Icon(Icons.menu),
                ),
              ],
            ),
          ),
          Row(children: [
              
            ],
          ),
          Builder(
            builder: (context) {
              var provider = context.watch<Page3Provider>();

              return Expanded(
                child: ListView.builder(
                  itemCount: provider.data.length,
                  itemBuilder: (context, index) {
                    // var provider = context.watch<Page3Provider>();

                    return Padding(
                      padding: EdgeInsets.only(
                        left: size.width * 0.04,
                        right: size.width * 0.04,
                        // top: size.height * 0.04,
                      ),
                      child: Card(
                        elevation: 30,

                        // color: Color(0xFF42429C),
                        child: Container(
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(40),
                            // color: Color(0xFF42429C),
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF42429C),
                                Color.fromARGB(255, 43, 43, 205),
                              ],
                            ),
                          ),
                          child: ListTile(
                            title: Text(
                              provider.data[index],
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'regular',
                              ),
                            ),
                            trailing: InkWell(
                              onTap: () {
                                var provider = context.read<Page3Provider>();
                                provider.remove(index);
                              },
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
