import 'package:flutter/material.dart';
import 'package:nebula/class/category.dart';
import 'package:nebula/screens/detailse.dart';

class ContainerSearch extends StatelessWidget {
  final Category data;

  const ContainerSearch({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final fallbackImage =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSCFKZqHad966TfcVcoSWIWvyo3SbB0-yRdsrpdlrdng&s=10';
    final imageUrl = data.mediaType == 'image'
        ? (data.url ?? data.thumbnailUrl)
        : (data.thumbnailUrl ?? data.url);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Detailse(data: data)),
        );
      },
      child: Container(
        width: 200,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Color(0xff00ffcc)),
          image: DecorationImage(
            image: NetworkImage(
              imageUrl?.isNotEmpty == true ? imageUrl! : fallbackImage,
            ),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomCenter,

        child: Text(
          data.title ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
