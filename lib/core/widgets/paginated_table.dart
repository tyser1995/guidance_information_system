import 'package:flutter/material.dart';

class GisPaginatedTable<T> extends StatelessWidget {
  final List<T> rows;
  final int totalCount;
  final int currentPage;
  final int pageSize;
  final List<DataColumn> columns;
  final DataRow Function(T item) rowBuilder;
  final void Function(int page) onPageChanged;
  final bool isLoading;

  const GisPaginatedTable({
    super.key,
    required this.rows,
    required this.totalCount,
    required this.currentPage,
    required this.pageSize,
    required this.columns,
    required this.rowBuilder,
    required this.onPageChanged,
    this.isLoading = false,
  });

  int get totalPages => (totalCount / pageSize).ceil();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isLoading)
          const LinearProgressIndicator(minHeight: 2)
        else
          const SizedBox(height: 2),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: columns,
                rows: rows.map(rowBuilder).toList(),
                headingRowHeight: 44,
                dataRowMinHeight: 48,
                dataRowMaxHeight: 56,
                showCheckboxColumn: false,
                border: TableBorder(
                  horizontalInside: BorderSide(
                    color: theme.colorScheme.outline.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ),
        ),
        _PaginationBar(
          currentPage: currentPage,
          totalPages: totalPages,
          totalCount: totalCount,
          pageSize: pageSize,
          onPageChanged: onPageChanged,
        ),
      ],
    );
  }
}

class _PaginationBar extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final int pageSize;
  final void Function(int) onPageChanged;

  const _PaginationBar({
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    required this.pageSize,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final start = totalCount == 0 ? 0 : currentPage * pageSize + 1;
    final end = (currentPage + 1) * pageSize > totalCount
        ? totalCount
        : (currentPage + 1) * pageSize;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            totalCount == 0 ? 'No records' : 'Showing $start–$end of $totalCount',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.first_page),
                onPressed: currentPage > 0 ? () => onPageChanged(0) : null,
                iconSize: 20,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed:
                    currentPage > 0 ? () => onPageChanged(currentPage - 1) : null,
                iconSize: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'Page ${totalPages == 0 ? 0 : currentPage + 1} of $totalPages',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: currentPage < totalPages - 1
                    ? () => onPageChanged(currentPage + 1)
                    : null,
                iconSize: 20,
              ),
              IconButton(
                icon: const Icon(Icons.last_page),
                onPressed: currentPage < totalPages - 1
                    ? () => onPageChanged(totalPages - 1)
                    : null,
                iconSize: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
