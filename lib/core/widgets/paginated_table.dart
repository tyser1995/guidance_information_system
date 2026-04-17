import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isLoading)
          const LinearProgressIndicator(minHeight: 2)
        else
          const SizedBox(height: 2),
        Expanded(
          child: DataTable2(
            columns: columns,
            rows: rows.map(rowBuilder).toList(),
            headingRowHeight: 44,
            dataRowHeight: 52,
            showCheckboxColumn: false,
            // minWidth triggers horizontal scroll on small screens
            minWidth: 640,
            headingRowColor: WidgetStateProperty.all(AppTheme.surface),
            border: TableBorder(
              top: const BorderSide(color: AppTheme.border),
              bottom: BorderSide.none,
              horizontalInside: const BorderSide(color: AppTheme.border),
              left: BorderSide.none,
              right: BorderSide.none,
            ),
            empty: const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No records found',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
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
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            totalCount == 0
                ? 'No records'
                : 'Showing $start–$end of $totalCount',
            style: const TextStyle(
                fontSize: 12, color: AppTheme.textSecondary),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.first_page),
                onPressed:
                    currentPage > 0 ? () => onPageChanged(0) : null,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: currentPage > 0
                    ? () => onPageChanged(currentPage - 1)
                    : null,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'Page ${totalPages == 0 ? 0 : currentPage + 1} of $totalPages',
                  style: const TextStyle(
                      fontSize: 12, color: AppTheme.textSecondary),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: currentPage < totalPages - 1
                    ? () => onPageChanged(currentPage + 1)
                    : null,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                icon: const Icon(Icons.last_page),
                onPressed: currentPage < totalPages - 1
                    ? () => onPageChanged(totalPages - 1)
                    : null,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
