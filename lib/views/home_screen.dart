import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_project/components/book_card_tile.dart';
import 'package:flutter_project/models/books_model.dart';
import 'package:flutter_project/services/api_service.dart';
import 'package:flutter_project/services/local_storage_service.dart';
import 'package:flutter_project/views/book_detail_screen.dart';
import 'package:flutter_project/views/my_library_screen.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ApiService apiService = ApiService();
  List<Results> allBooks = [];
  List<Results> filteredBooks = [];
  bool isLoading = false;
  String errorMessage = "";

  Set<int> myLibraryIds = {};

  String searchQuery = "";

  final TextEditingController searchController = TextEditingController();

  Future<void> loadBooks() async {
    if (isLoading) return;

    try {
      setState(() {
        isLoading = true;
      });

      List<Results> books = [];
      String? nextUrl = "http://gutendex.com/books/";

      while (nextUrl != null && books.length < 200) {
        final data = await apiService.fetchBooks(nextUrl);

        books.addAll(
          (data.results ?? []).where((book) => book.formats?.imageJpeg != null),
        );

        nextUrl = data.next;
      }

      setState(() {
        allBooks = books.take(200).toList();
      });

      searchBooks(searchQuery);
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load books.";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void searchBooks(String query) {
    setState(() {
      searchQuery = query.trim();

      filteredBooks = allBooks.where((book) {
        return (book.title ?? "").toLowerCase().contains(
          searchQuery.toLowerCase(),
        );
      }).toList();
    });
  }

  LocalStorageService lsService = LocalStorageService();
  String userName = "";

  Future<void> loadNameAndUsername() async {
    final data = await lsService.getData();

    setState(() {
      userName = data.toString().split(" ").first;
    });
  }

  @override
  void initState() {
    loadNameAndUsername();
    loadBooks();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Welcome Back, $userName",
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),

                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyLibraryScreen(
                            allBooks: allBooks,
                            myLibraryIds: myLibraryIds,
                          ),
                        ),
                      );
                    },
                    iconSize: 32,
                    color: Colors.black,
                    icon: Icon(Icons.menu_book_rounded),
                  ),
                ],
              ),

              SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: searchController,
                  textInputAction: TextInputAction.search,
                  onChanged: (value) {
                    searchBooks(value);
                  },
                  decoration: InputDecoration(
                    hintText: "Search books",
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchController.clear();
                              searchBooks("");
                            },
                            icon: Icon(Icons.close),
                          )
                        : null,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              SizedBox(height: 16),

              CarouselSlider(
                items:
                    [
                      "assets/images/book_image_1.jpg",
                      "assets/images/book_image_2.jpg",
                      "assets/images/book_image_3.jpg",
                      "assets/images/book_image_4.jpg",
                    ].map((image) {
                      return Container(
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.asset(
                            image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }).toList(),
                options: CarouselOptions(
                  height: 150,
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 3),
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  enableInfiniteScroll: true,
                ),
              ),

              SizedBox(height: 16),

              Expanded(
                child: isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: Colors.black,
                          strokeWidth: 3,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          await loadBooks();
                        },
                        child: GridView.builder(
                          itemCount: filteredBooks.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            final findBook = filteredBooks[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BookDetailScreen(
                                      findBook: findBook,
                                      myLibraryIds: myLibraryIds,
                                    ),
                                  ),
                                );
                              },
                              child: BookCardTile(findBook: findBook),
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
