import 'package:book_store/core/extensions/theme_extensions.dart';
import 'package:book_store/core/ui/constants/kit_colors.dart';
import 'package:flutter/material.dart';

class BookListView extends StatefulWidget {
  const BookListView({super.key});

  @override
  State<BookListView> createState() => _BookListViewState();
}

class _BookListViewState extends State<BookListView>
    with SingleTickerProviderStateMixin {
  final SearchController _searchController = SearchController();

  // Dummy data representing books from an API
  final List<_Book> _kBooks = <_Book>[
    const _Book(title: 'The Lord of the Rings', author: 'J.R.R. Tolkien'),
    const _Book(title: 'The Hobbit', author: 'J.R.R. Tolkien'),
    const _Book(title: 'Pride and Prejudice', author: 'Jane Austen'),
    const _Book(title: 'To Kill a Mockingbird', author: 'Harper Lee'),
    const _Book(title: '1984', author: 'George Orwell'),
    const _Book(title: 'The Great Gatsby', author: 'F. Scott Fitzgerald'),
    const _Book(title: 'Moby Dick', author: 'Herman Melville'),
    const _Book(title: 'War and Peace', author: 'Leo Tolstoy'),
    const _Book(title: 'The Catcher in the Rye', author: 'J. D. Salinger'),
    const _Book(title: 'Brave New World', author: 'Aldous Huxley'),
  ];

  List<_Book> _filteredBooks = [];

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // Initially, show all books.
    _filteredBooks = _kBooks;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    setState(() {
      if (query.isEmpty) {
        _filteredBooks = _kBooks;
      } else {
        _filteredBooks = _kBooks.where((book) {
          final titleMatch = book.title.toLowerCase().contains(
            query.toLowerCase(),
          );
          final authorMatch = book.author.toLowerCase().contains(
            query.toLowerCase(),
          );
          return titleMatch || authorMatch;
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final kitColors = context.kitColors;
    final lgTopBorderRadius = context.borderRadius.lgTop;
    final textStyles = context.textStyles;
    const preferredHeight = kToolbarHeight + 24.0;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: preferredHeight,
          title: SearchBar(
            controller: _searchController,
            hintText: 'Search books by title or author...',
            leading: const Icon(Icons.search),

            trailing: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.clear),
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(preferredHeight),
            child: Container(
              height: preferredHeight - 24,
              decoration: BoxDecoration(
                color: kitColors.desertWhite,
                borderRadius: lgTopBorderRadius,
              ),
              child: TabBar(
                padding: const EdgeInsets.only(top: 10),
                controller: _tabController,
                labelStyle: textStyles.lg.copyWith(
                  fontWeight: FontWeight.normal,
                  color: kitColors.sandYellow,
                ),
                dividerColor: kitColors.neutral400,
                indicatorColor: kitColors.sandYellow,
                unselectedLabelStyle: textStyles.lg.copyWith(
                  fontWeight: FontWeight.normal,
                  color: kitColors.neutral400,
                ),
                tabs: const <Widget>[
                  Tab(text: 'Search Results'),
                  Tab(text: 'Favorites'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: <Widget>[
            _buildSearchResults(),
            _buildFavorites(),
          ],
        ),
      ),
    );
  }

  Widget _buildFavorites() {
    return const Center(
      child: Text('Your favorite books will appear here.'),
    );
  }

  Widget _buildSearchResults() {
    if (_searchController.text.isNotEmpty && _filteredBooks.isEmpty) {
      return const Center(child: Text('No books found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 32),
      itemCount: _filteredBooks.length,
      itemBuilder: (context, index) {
        final book = _filteredBooks[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Card(
            elevation: 0,
            color: KitColors.sky200,
            child: InkWell(
              splashFactory: InkRipple.splashFactory,
              splashColor: KitColors.sandYellow,
              borderRadius: context.borderRadius.sm,
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: <Widget>[
                    Placeholder(
                      color: context.kitColors.neutral300,
                      child: const SizedBox(
                        width: 50,
                        height: 75,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              book.title,
                              style: context.textStyles.lg.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              book.author,
                              style: context.textStyles.standard,
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.amber[700],
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '4.5',
                                  style: context.textStyles.standard,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 45),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// A simple data class for our book data.
class _Book {
  const _Book({required this.title, required this.author});
  final String title;
  final String author;
}
