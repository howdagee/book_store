import 'package:book_store/features/books/presentation/book_list/book_list_view.dart';
import 'package:book_store/core/navigation/route_data.dart';
import 'package:book_store/features/common/not_found/not_found_view.dart';

final routes = [
  RouteEntry(path: '/', builder: (key, routeData) => const BookListView()),
  RouteEntry(path: '/404', builder: (key, routeData) => const NotFoundView()),
];
