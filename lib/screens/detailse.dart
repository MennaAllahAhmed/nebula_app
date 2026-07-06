import 'package:flutter/material.dart';
import 'package:nebula/class/category.dart';

// ignore: must_be_immutable
class Detailse extends StatelessWidget {
  final Category data;
  const Detailse({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final fallbackImage =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSCFKZqHad966TfcVcoSWIWvyo3SbB0-yRdsrpdlrdng&s=10';
    final imageUrl = data.mediaType == 'image'
        ? (data.url ?? data.thumbnailUrl)
        : (data.thumbnailUrl ?? data.url);

    return Scaffold(
      backgroundColor: Color(0xff1F2428),
      body: Column(
        children: [
          Image.network(
            imageUrl?.isNotEmpty == true ? imageUrl! : fallbackImage,
            height: 400,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Expanded(
            child: Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Color(0xff1F2428),
                border: Border(
                  top: BorderSide(color: Color(0xFF00FFCC), width: 2),
                ),
              ),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Center(
                    child: Text(
                      data.title ?? '',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    data.explanation ?? '',
                    style: TextStyle(color: Colors.white, fontSize: 18),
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
