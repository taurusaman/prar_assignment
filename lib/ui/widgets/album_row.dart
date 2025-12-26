import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AlbumRow extends StatefulWidget {
  final List photos; 
  const AlbumRow({super.key, required this.photos});

  @override
  State<AlbumRow> createState() => _AlbumRowState();
}

class _AlbumRowState extends State<AlbumRow> {
  static const int kInfiniteCount = 500;
  static const double itemWidth = 160.0;
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    final startIndex = kInfiniteCount ~/ 2;
    _controller = ScrollController(initialScrollOffset: startIndex * itemWidth);
    //_controller = ScrollController(initialScrollOffset: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    if (photos.isEmpty) return const Center(child: Text('No photos'));

    return ListView.builder(
      controller: _controller,
      scrollDirection: Axis.horizontal,
      itemCount: kInfiniteCount,
      //itemCount: widget.photos.length,
      itemBuilder: (context, index) {
        final p = photos[index % photos.length];
        final imageUrl = (p is Map) ? p['thumbnailUrl'] ?? p['url'] : p.thumbnailUrl;
        debugPrint("Image URL is: $imageUrl");
        final title = (p is Map) ? p['title'] ?? '' : p.title;
        return SizedBox(
          width: itemWidth,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: 
                    
                    Image.network(
                       //imageUrl,
                       "https://picsum.photos/600",
                       fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          //if (loadingProgress == null) return child;

                          return Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade700,
                                borderRadius: BorderRadius.circular(8), 
                              ),
                            ),
                          );
                        },

                        errorBuilder: (c, e, s) => Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.image_not_supported)
                        )
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        );
      },
    );
  }
}
