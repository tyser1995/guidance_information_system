import 'package:flutter/material.dart';

class FilterBar extends StatelessWidget {
  final List<Widget> filters;
  final VoidCallback? onReset;

  const FilterBar({super.key, required this.filters, this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.filter_list, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              spacing: 10,
              runSpacing: 8,
              children: filters,
            ),
          ),
          if (onReset != null)
            TextButton.icon(
              onPressed: onReset,
              icon: const Icon(Icons.clear_all, size: 16),
              label: const Text('Reset'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[600],
                visualDensity: VisualDensity.compact,
              ),
            ),
        ],
      ),
    );
  }
}

class FilterDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<(String, String)> items;
  final void Function(String?) onChanged;
  final double minWidth;

  const FilterDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.minWidth = 140,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: minWidth),
      child: IntrinsicWidth(
        child: DropdownButtonFormField<String>(
          value: value?.isEmpty ?? true ? null : value,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: label,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            isDense: true,
          ),
          items: [
            const DropdownMenuItem(value: '', child: Text('All')),
            ...items.map((item) => DropdownMenuItem(
                  value: item.$1,
                  child: Text(item.$2),
                )),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class SearchField extends StatefulWidget {
  final String initialValue;
  final void Function(String) onSearch;
  final String hintText;
  final double width;

  const SearchField({
    super.key,
    required this.initialValue,
    required this.onSearch,
    this.hintText = 'Search...',
    this.width = 240,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: 160, maxWidth: widget.width),
      child: TextField(
        controller: _ctrl,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: const Icon(Icons.search, size: 18),
          suffixIcon: _ctrl.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 16),
                  onPressed: () {
                    _ctrl.clear();
                    widget.onSearch('');
                  },
                )
              : null,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          isDense: true,
        ),
        onChanged: widget.onSearch,
      ),
    );
  }
}
