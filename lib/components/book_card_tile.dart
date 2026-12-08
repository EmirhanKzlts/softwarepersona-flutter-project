import 'package:material_ui/material_ui.dart';
import 'package:flutter_project/models/books_model.dart';

class BookCardTile extends StatelessWidget {
  final Results findBook;

  const new({super.key, required this.findBook});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black26,
            offset: Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: ClipRRect(
                child: Image.network(
                  findBook.formats?.imageJpeg ?? "",
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
                borderRadius: BorderRadiusGeometry.vertical(
                  top: Radius.circular(12),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  findBook.title!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 2),

                Text(
                  "Written by ${findBook.authors?.map((author) => author.name).join(", ")}",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
