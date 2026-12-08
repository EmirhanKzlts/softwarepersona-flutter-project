import 'package:material_ui/material_ui.dart';
import 'package:flutter_project/models/books_model.dart';

class BookDetailScreen extends StatefulWidget {
  final Results findBook;
  final Set<int> myLibraryIds;

  const new({super.key, required this.findBook, required this.myLibraryIds});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final bool isInLibrary = widget.myLibraryIds.contains(widget.findBook.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Back"), backgroundColor: Colors.white),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                widget.findBook.formats?.imageJpeg ?? "",
                width: double.infinity,
                height: 350,
                fit: BoxFit.contain,
              ),

              Padding(
                padding: EdgeInsetsGeometry.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.findBook.title!,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Written by ${widget.findBook.authors?.map((author) => author.name).join(", ") ?? ""}",
                      style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    SizedBox(height: 16),

                    Text(
                      "About Book",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      widget.findBook.summaries?.join("\n\n") ?? "",
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.justify,
                    ),

                    SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: isInLibrary
                          ? () {
                              setState(() {
                                widget.myLibraryIds.remove(widget.findBook.id);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Removed from Library"),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.green,
                                  margin: EdgeInsets.only(
                                    bottom: 100,
                                    left: 20,
                                    right: 20,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              );
                            }
                          : () {
                              setState(() {
                                widget.myLibraryIds.add(widget.findBook.id!);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Added to Library"),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.green,
                                  margin: EdgeInsets.only(
                                    bottom: 100,
                                    left: 20,
                                    right: 20,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isInLibrary
                            ? Colors.red.shade400
                            : Colors.black,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: Text(
                        isInLibrary
                            ? "Remove From My Library"
                            : "Add To My Library",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),

                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
