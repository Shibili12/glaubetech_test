import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/data/models/album_model.dart';
import 'package:google_fonts/google_fonts.dart';

class AlbumTile extends StatelessWidget {
  final AlbumModel albums;
  const AlbumTile({super.key, required this.albums});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 250,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.all(8),
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  // image: DecorationImage(image: NetworkImage(albums.url)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network(
                  height: 150,
                  width: double.infinity,
                  albums.url,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) => Center(
                    child: CircularProgressIndicator(
                      color: Apptheme().appblue,
                    ),
                  ),
                  errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(
                    Icons.image,
                    color: Colors.black,
                  )),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  albums.title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      color: Apptheme().appblue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
