import 'package:flutter/material.dart';
import 'package:nebula/class/category.dart';
import 'package:nebula/screens/detailse.dart';
import 'package:nebula/screens/search.dart';
import 'package:nebula/services/elements.dart';

// ignore: camel_case_types
class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

// ignore: camel_case_types
class _homeState extends State<home> {
  List<Category> data = [];
  bool isLoading = true;
  @override
  void initState() {
    loadData();
    super.initState();
  }

  Future<void> loadData() async {
    List<Category> loaddata = await Elements().getHttp();
    setState(() {
      data = loaddata;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Category displayItem = data.isNotEmpty
        ? data.firstWhere(
            (item) => item.mediaType == 'image' && item.url?.isNotEmpty == true,
            orElse: () => data.first,
          )
        : Category();
    final imageUrl = displayItem.url?.isNotEmpty == true
        ? displayItem.url!
        : (displayItem.thumbnailUrl?.isNotEmpty == true
              ? displayItem.thumbnailUrl!
              : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSCFKZqHad966TfcVcoSWIWvyo3SbB0-yRdsrpdlrdng&s=10');

    return Scaffold(
      backgroundColor: Color(0xff1F162B),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : data.isEmpty
          ? Center(
              child: Text(
                'No data available',
                style: TextStyle(
                  fontFamily: 'font',
                  color: Color(0xff00ffcc),
                  fontSize: 40,
                  shadows: [
                    Shadow(
                      color: Color(0xff00ffcc),
                      offset: Offset(0, 2),
                      blurRadius: 30,
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Spacer(flex: 1),
                Row(
                  children: [
                    Spacer(flex: 1),
                    Text(
                      'SPACE ODYS...',
                      style: TextStyle(
                        fontFamily: 'font',
                        fontSize: 40,
                        color: Color(0xff62A1B6),
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: Color(0xff00ffcc),
                            offset: Offset(0, 2),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                    ),
                    Spacer(flex: 3),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Search()),
                        );
                      },
                      icon: Icon(
                        Icons.search,
                        fontWeight: FontWeight.bold,
                        size: 40,
                        color: Color(0xff62A1B6),
                        shadows: [
                          Shadow(
                            color: Color(0xff00ffcc),
                            offset: Offset(0, 2),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                    ),
                    Spacer(flex: 1),
                  ],
                ),
                Spacer(flex: 2),
                Container(
                  height: 400,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    border: Border(
                      left: BorderSide(color: Color(0xFF00FFCC), width: 4),
                      right: BorderSide(color: Color(0xFF00FFCC), width: 4),
                      top: BorderSide(color: Color(0xFF00FFCC), width: 4),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, -14),
                  child: Container(
                    width: 350,
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color(0xFF00FFCC), width: 4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            displayItem.title ?? '',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            displayItem.explanation ?? '',
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffA611FE),
                              foregroundColor: Colors.white,
                              minimumSize: Size(double.infinity, 40),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      Detailse(data: displayItem),
                                ),
                              );
                            },
                            child: Text(
                              'see more',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Spacer(flex: 4),
              ],
            ),
    );
  }
}
