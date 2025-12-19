import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vishwa_pandiyan/components.dart';

/// Gallery item data model
class GalleryItem {
  final String imagePath;
  final String heading;
  final String description;

  const GalleryItem({
    required this.imagePath,
    required this.heading,
    required this.description,
  });
}

/// Gallery data - Add your images here
/// Place your images in the assets/gallery/ folder
/// Then add entries to this list with the image path, heading, and description
final List<GalleryItem> galleryItems = [
  // Example entries - replace with your own images
  // GalleryItem(
  //   imagePath: 'assets/gallery/image1.jpg',
  //   heading: 'Project Title',
  //   description: 'Description of your project or photo',
  // ),
  // GalleryItem(
  //   imagePath: 'assets/gallery/image2.jpg',
  //   heading: 'Another Project',
  //   description: 'Another description',
  // ),
];

/// The main widget for displaying the gallery section.
class Gallery extends StatefulWidget {
  const Gallery({Key? key}) : super(key: key);

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  @override
  Widget build(BuildContext context) {
    bool isWeb = MediaQuery.of(context).size.width > 800;

    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
        endDrawer: const DrawersMobile(),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.0,
          iconTheme: const IconThemeData(size: 25.0, color: Colors.black),
          title: isWeb ? const TabsWebList() : null,
          actions: [
            if (!isWeb)
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.black),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                backgroundColor: Colors.white,
                iconTheme: const IconThemeData(size: 35.0, color: Colors.black),
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: !isWeb,
                  title: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(3.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: isWeb ? 7.0 : 4.0),
                    child: AbelCustom(
                      text: "Gallery",
                      size: isWeb ? 30.0 : 24.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Image.asset(
                    "assets/Blog Post.jpg",
                    filterQuality: FilterQuality.high,
                    fit: BoxFit.cover,
                  ),
                ),
                expandedHeight: isWeb ? 500.0 : 400.0,
              ),
            ];
          },
          body: galleryItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No photos yet',
                        style: GoogleFonts.openSans(
                          fontSize: 18.0,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32.0),
                        child: Text(
                          'Add images to the galleryItems list in gallery.dart',
                          style: GoogleFonts.openSans(
                            fontSize: 14.0,
                            color: Colors.grey[500],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final isWebLayout = constraints.maxWidth > 800;
                    return GridView.builder(
                      padding: const EdgeInsets.all(16.0),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isWebLayout ? 4 : 2,
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                      ),
                      itemCount: galleryItems.length,
                      itemBuilder: (context, index) {
                        final item = galleryItems[index];
                        final hasMetadata =
                            item.heading.isNotEmpty || item.description.isNotEmpty;

                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  item.imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[300],
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.error, color: Colors.grey),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Image not found',
                                            style: GoogleFonts.openSans(
                                              fontSize: 12.0,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                // Gradient overlay for text readability
                                if (hasMetadata)
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withOpacity(0.7),
                                          ],
                                        ),
                                      ),
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (item.heading.isNotEmpty)
                                            Text(
                                              item.heading,
                                              style: GoogleFonts.openSans(
                                                fontSize: isWebLayout ? 16.0 : 14.0,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          if (item.heading.isNotEmpty &&
                                              item.description.isNotEmpty)
                                            const SizedBox(height: 4),
                                          if (item.description.isNotEmpty)
                                            Text(
                                              item.description,
                                              style: GoogleFonts.openSans(
                                                fontSize: isWebLayout ? 12.0 : 11.0,
                                                color: Colors.white,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}
