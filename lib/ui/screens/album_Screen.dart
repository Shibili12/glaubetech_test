import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/providers/album_provider.dart';
import 'package:glaubetech_test/ui/widgets/album_tile.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  @override
  void initState() {
    Future.microtask(() {
      Provider.of<AlbumProvider>(context, listen: false).fetchAlbums();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final albumProvider = Provider.of<AlbumProvider>(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 12, 10),
              child: Text(
                "Albums",
                style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: albumProvider.loading
                  ? SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.8,
                        child: Center(
                            child: CircularProgressIndicator(
                          color: Apptheme().appblue,
                        )),
                      ),
                    )
                  : albumProvider.albums.isEmpty
                      ? SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.8,
                              child: Text("No Albums found")),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: albumProvider.albums.length,
                          itemBuilder: (context, index) {
                            return AlbumTile(
                                albums: albumProvider.albums[index]);
                          }),
            )
          ],
        ),
      ),
    );
  }
}
