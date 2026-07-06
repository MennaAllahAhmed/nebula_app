import 'package:flutter/material.dart';
import 'package:nebula/class/category.dart';
import 'package:nebula/services/elements.dart';
import 'package:nebula/widgets/container_search.dart';
import 'package:nebula/widgets/loading.dart';
import 'package:nebula/widgets/not_found_result.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  List<Category> data = [];
  bool isLoading = true;
  bool hasError = false;
  String searchQuery = '';
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      List<Category> loaddata = await Elements().getHttp(count: 100);
      setState(() {
        data = loaddata;
        isLoading = false;
        hasError = false;
      });
    } catch (e) {
      setState(() {
        data = [];
        isLoading = false;
        hasError = true;
      });
    }
  }

  List<Category> get filteredData {
    if (searchQuery.isEmpty) return data;
    return data.where((item) {
      final String title = item.title?.toLowerCase() ?? '';
      return title.contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1F162B),
      body: Column(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Text(
                'COSMIC GALLERY',
                style: TextStyle(
                  fontFamily: 'font',
                  fontSize: 37,
                  color: Color(0xffA611FE),
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Color(0xffA611FE),
                      offset: Offset(0, 2),
                      blurRadius: 15,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: searchController,
              cursorColor: Color(0xFF00FFCC),
              style: TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.trim();
                });
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xff2A213F),
                prefixIcon: Icon(Icons.search, color: Color(0xff62A1B6)),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: Color(0xff62A1B6)),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchQuery = '';
                          });
                        },
                      )
                    : null,
                hintText: 'Search Galaxies',
                hintStyle: TextStyle(
                  color: Color(0xff62A1B6),
                  fontWeight: FontWeight.bold,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Color(0xFF00FFCC)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Color(0xFF00FFCC)),
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? loading()
                : data.isEmpty
                ? notFoundResult(
                    isError: hasError,
                    onRetry: hasError ? loadData : null,
                  )
                : filteredData.isEmpty
                ? notFoundResult()
                : ListView(
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 15,
                        alignment: WrapAlignment.start,
                        children: filteredData.map((e) {
                          return ContainerSearch(data: e);
                        }).toList(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
