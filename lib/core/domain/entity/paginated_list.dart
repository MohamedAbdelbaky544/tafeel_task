class PaginatedList<T> {
  final int totalPages;
  final int page;
  final List<T> data;

  PaginatedList({
    required this.totalPages,
    required this.page,
    required this.data,
  });
}
