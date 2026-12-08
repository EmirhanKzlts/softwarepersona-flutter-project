import 'package:flutter_project/components/empty_library.dart';
import 'package:flutter_project/components/mini_card_tile.dart';
import 'package:flutter_project/models/books_model.dart';
import 'package:material_ui/material_ui.dart';

class MyLibraryScreen extends StatefulWidget {
  final List<Results> allBooks;
  final Set<int> myLibraryIds;

  const new({super.key, required this.allBooks, required this.myLibraryIds});

  @override
  State<MyLibraryScreen> createState() => _MyLibraryScreenState();
}

class _MyLibraryScreenState extends State<MyLibraryScreen> {
  @override
  Widget build(BuildContext context) {
    final List myLibraryBooks = widget.allBooks
        .where((element) => widget.myLibraryIds.contains(element.id))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("My Library"), backgroundColor: Colors.white),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: myLibraryBooks.isEmpty
                    ? EmptyLibrary()
                    : ListView.builder(
                        itemCount: myLibraryBooks.length,
                        itemBuilder: (context, index) {
                          final item = myLibraryBooks[index];

                          return MiniCardTile(
                            title: item.title,
                            imageUrl: item.formats?.imageJpeg ?? "",
                            onRemove: () {
                              setState(() {
                                widget.myLibraryIds.remove(item.id);
                              });
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
