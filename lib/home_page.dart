import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(
        color: const Color.fromARGB(142, 0, 0, 0),
      ),

      borderRadius: BorderRadius.all(
        Radius.circular(25),
      ),
    );
    final List<String> brand = const [
      'All',
      'Nike',
      'Addidas',
      'Bata',
    ];
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(
          10,
          0,
          10,
          0,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(
                      15,
                    ),
                    child: Text(
                      'Shoes\nCollection',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.search,
                        ),

                        hintText: 'Search',

                        border: border,
                        enabledBorder: border,
                        focusedBorder: border,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection:
                      Axis.horizontal,

                  itemCount: brand.length,
                  itemBuilder: (context, index) {
                    final name = brand[index];
                    return Padding(
                      padding:
                          const EdgeInsets.fromLTRB(
                            8,
                            0,
                            8,
                            0,
                          ),
                      child: Chip(
                        padding:
                            EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadiusGeometry.circular(
                                25,
                              ),
                        ),
                        side: BorderSide(
                          style: BorderStyle.none,
                        ),

                        backgroundColor:
                            const Color.fromARGB(
                              15,
                              0,
                              0,
                              0,
                            ),
                        label: Text(
                          name,
                          style: TextStyle(
                            fontWeight:
                                FontWeight.w600,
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
      ),
    );
  }
}
