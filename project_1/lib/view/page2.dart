// import 'dart:nativewrappers/_internal/vm/lib/ffi_patch.dart';

import 'package:flutter/material.dart';
import 'package:project_1/controller/provider/page2_provider.dart';
import 'package:project_1/view/page3.dart';
import 'package:provider/provider.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  void initState() {
    context.read<Page2Provider>().getCityWeather(  
      context.read<Page2Provider>().controller.text,context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      // backgroundColor: Color(0xFFf8f7fc),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/backs.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: size.width * 0.42),
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        size: 30,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(left: size.width * 0.30),
                    child: Center(
                      child: Center(
                        child: IconButton(
                          icon: Icon(Icons.add, size: 30, color: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Page3()),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Builder(
              builder: (context) {
                var provider = context.watch<Page2Provider>();
                if (provider.weatherdata == null) {
                  return Center(child: CircularProgressIndicator());
                }
                return provider.weatherdata == null
                    ? CircularProgressIndicator()
                    : Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.location_city_outlined,
                                color: Colors.white,
                                size: 30,
                              ),
                              SizedBox(width: 6),
                              Text(
                                provider.weatherdata?.name??"",
                                style: TextStyle(
                                  color: Colors.white,

                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                  fontFamily: 'regular',
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: size.height * 0.08),
                            child: Container(
                              decoration: BoxDecoration(
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: Colors.grey.withOpacity(0.2),
                                //     blurRadius: 80,
                                //     spreadRadius: 6,
                                //     offset: Offset(2, 2),
                                //   ),
                                // ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    provider.checkIcon(
                                      provider.weatherdata?.weather?[0].main??0,
                                    ),
                                    height: 200,
                                    width: 250,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: size.width * 0.06,
                              top: size.height * 0.06,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  provider.weatherdata?.weather?[0].main ?? 0
                                      .toString(),
                                  style: TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                    fontFamily: 'regular',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: size.width * 0.06),
                            child: Row(
                              children: [
                                Text(
                                  '${(provider.weatherdata?.main?.tempMin ?? 0 - 273.15).round()}°',
                                  style: TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.bold,
                                    fontSize: 50,
                                    fontFamily: 'regular',
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.35,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.arrow_upward,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        '${(provider.weatherdata?.main?.tempMax ?? 0 - 273.15).round()}°',
                                        style: TextStyle(
                                          fontFamily: 'regular',
                                          color: Colors.white,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                          left: size.width * 0.04,
                                        ),

                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.arrow_downward,
                                              size: 20,
                                              color: Colors.white,
                                            ),
                                            Text(
                                              '${(provider.weatherdata?.main?.tempMin ?? 0 - 273.15).round()}°',
                                              style: TextStyle(
                                                fontFamily: 'regular',
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Padding(
                          //   padding: EdgeInsets.only(top: size.height * 0.08),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Image.asset(
                          //         // provider.checkIcon(provider.weatherdata['weather'][0]['main']),
                          //         // provider.bottom,
                          //         height: 190,
                          //         width: 375,
                          //         // fit: BoxFit.cover,
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
