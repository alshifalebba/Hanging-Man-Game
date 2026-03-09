import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hangingman/alphabets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showFirst = false;

  bool showSecond = false;

  bool showThird = false;

  bool showFourth = false;

  String selectedWord = "";

  int hangPerson = 0;

  List<String> wrongWords = [];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    WidgetsBinding.instance.addPostFrameCallback((e) {
      if (showFirst && showSecond && showThird && showFourth && mounted) {
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: SizedBox(
                height: 200,
                width: 250,
                child: AlertDialog(
                  content: Column(
                    children: [
                      Text("Congrats.. you won"),
                      ElevatedButton(
                        onPressed: () {
                          showFirst = false;
                          showSecond = false;
                          showThird = false;
                          showFourth = false;
                          wrongWords.clear();
                          hangPerson = 0;
                          setState(() {});
                          Navigator.pop(context);
                        },
                        child: Text("Ok"),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 50,
              ),
              itemBuilder: (context, index) {
                return Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1,
                      color: Colors.blueGrey.withValues(alpha: 0.3),
                    ),
                  ),
                );
              },
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Row(
                          children: [
                            Icon(
                              Icons.diamond_outlined,
                              size: 30,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 5),
                            Text(
                              "84",
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        child: Row(
                          children: [
                            SizedBox(
                              height: 70,
                              width: 60,
                              child: Image.asset("assets/images/trophy.png"),
                            ),

                            Text(
                              "0",
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          border: Border.all(width: 3, color: Colors.black),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(Icons.pause, size: 30, color: Colors.green),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 356,
                        width: 300,

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Container(
                              height: 50,
                              width: 200,
                              decoration: BoxDecoration(
                                border: Border.all(width: 3),
                              ),
                              child: Center(
                                child: Text(
                                  "Colors",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 25,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                showFirst
                                    ? Text(
                                        "B",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 25,
                                        ),
                                      )
                                    : SizedBox(
                                        height: 2,
                                        width: 30,
                                        child: Divider(
                                          color: Colors.black,
                                          thickness: 3,
                                        ),
                                      ),

                                SizedBox(width: 5),
                                showSecond
                                    ? Text(
                                        "L",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 25,
                                        ),
                                      )
                                    : SizedBox(
                                        height: 2,
                                        width: 30,
                                        child: Divider(
                                          color: Colors.black,
                                          thickness: 3,
                                        ),
                                      ),
                                SizedBox(width: 5),

                                showThird
                                    ? Text(
                                        "U",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 25,
                                        ),
                                      )
                                    : SizedBox(
                                        height: 2,
                                        width: 30,
                                        child: Divider(
                                          color: Colors.black,
                                          thickness: 3,
                                        ),
                                      ),

                                SizedBox(width: 5),
                                showFourth
                                    ? Text(
                                        "E",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 25,
                                        ),
                                      )
                                    : SizedBox(
                                        height: 2,
                                        width: 30,
                                        child: Divider(
                                          color: Colors.black,
                                          thickness: 3,
                                        ),
                                      ),
                              ],
                            ),
                            SizedBox(
                              height: 150,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: GridView.builder(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 9,
                                          ),
                                      itemCount: letters.length,
                                      itemBuilder: (context, index) {
                                        if (wrongWords.contains(
                                          letters[index],
                                        )) {
                                          return Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Text(
                                                letters[index],
                                                style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 25,
                                                ),
                                              ),
                                              Icon(
                                                Icons.cancel,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                            ],
                                          );
                                        }

                                        if (index >= 18) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              left: 20,
                                            ),
                                            child: GestureDetector(
                                              onTap: () {
                                                selectedWord = letters[index];
                                                print(letters[index]);
                                                if (selectedWord == "B") {
                                                  showFirst = true;
                                                } else if (selectedWord ==
                                                    "L") {
                                                  showSecond = true;
                                                } else if (selectedWord ==
                                                    "U") {
                                                  showThird = true;
                                                } else if (selectedWord ==
                                                    "E") {
                                                  showFourth = true;
                                                } else {
                                                  wrongWords.add(
                                                    letters[index],
                                                  );
                                                  hangPerson++;
                                                  if (hangPerson > 6) {
                                                    hangPerson == 0;
                                                    wrongWords.clear();
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return Dialog(
                                                          child: SizedBox(
                                                            height: 200,
                                                            width: 250,
                                                            child: AlertDialog(
                                                              content: Column(
                                                                children: [
                                                                  Text(
                                                                    "Congrats.. you Killed  ",
                                                                  ),
                                                                  ElevatedButton(
                                                                    onPressed: () {
                                                                      showFirst =
                                                                          false;
                                                                      showSecond =
                                                                          false;
                                                                      showThird =
                                                                          false;
                                                                      showFourth =
                                                                          false;
                                                                      wrongWords
                                                                          .clear();
                                                                      hangPerson =
                                                                          0;
                                                                      setState(
                                                                        () {},
                                                                      );
                                                                      Navigator.pop(
                                                                        context,
                                                                      );
                                                                    },
                                                                    child: Text(
                                                                      "Ok",
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }
                                                }

                                                setState(() {});
                                              },
                                              child: Text(
                                                letters[index],
                                                style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 25,
                                                ),
                                              ),
                                            ),
                                          );
                                        }

                                        return GestureDetector(
                                          onTap: () {
                                            selectedWord = letters[index];
                                            print(letters[index]);
                                            if (selectedWord == "B") {
                                              showFirst = true;
                                            } else if (selectedWord == "L") {
                                              showSecond = true;
                                            } else if (selectedWord == "U") {
                                              showThird = true;
                                            } else if (selectedWord == "E") {
                                              showFourth = true;
                                            } else {
                                              wrongWords.add(letters[index]);
                                              hangPerson++;
                                              if (hangPerson > 6) {
                                                hangPerson == 0;
                                                wrongWords.clear();
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return Dialog(
                                                      child: SizedBox(
                                                        height: 200,
                                                        width: 250,
                                                        child: AlertDialog(
                                                          content: Column(
                                                            children: [
                                                              Text(
                                                                "Congrats.. you Killed ",
                                                              ),
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  showFirst =
                                                                      false;
                                                                  showSecond =
                                                                      false;
                                                                  showThird =
                                                                      false;
                                                                  showFourth =
                                                                      false;
                                                                  wrongWords
                                                                      .clear();
                                                                  hangPerson =
                                                                      0;
                                                                  setState(
                                                                    () {},
                                                                  );
                                                                  Navigator.pop(
                                                                    context,
                                                                  );
                                                                },
                                                                child: Text(
                                                                  "Ok",
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              }
                                            }

                                            setState(() {});
                                          },
                                          child: Text(
                                            letters[index],
                                            style: TextStyle(
                                              color: Colors.blue,
                                              fontSize: 25,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // SizedBox(width: 10,),
                    Expanded(
                      child: Container(
                        height: 356,
                        width: 300,
                        // color: Colors.brown,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "Level 1",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 25,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  height: 250,
                                  width: 250,

                                  child: hangPerson == 0
                                      ? Image.asset(
                                          "assets/images/0.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 1
                                      ? Image.asset(
                                          "assets/images/1.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 2
                                      ? Image.asset(
                                          "assets/images/2.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 3
                                      ? Image.asset(
                                          "assets/images/3.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 4
                                      ? Image.asset(
                                          "assets/images/4.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 5
                                      ? Image.asset(
                                          "assets/images/5.png",
                                          color: Colors.black,
                                        )
                                      : hangPerson == 6
                                      ? Image.asset(
                                          "assets/images/6.png",
                                          color: Colors.black,
                                        )
                                      : SizedBox(),
                                ),
                                Column(
                                  children: [
                                    SizedBox(height: 60),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.diamond_outlined,
                                          size: 30,
                                          color: Colors.blue,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          "10",
                                          style: TextStyle(
                                            fontSize: 25,
                                            color: Colors.blue,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          width: 3,
                                          color: Colors.black,
                                        ),
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Icon(
                                        Icons.lightbulb,
                                        size: 30,
                                        color: Colors.yellow,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
