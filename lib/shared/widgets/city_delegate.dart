import 'package:flutter/material.dart';

class DistrictSearchDelegate extends SearchDelegate<String> {
  static const districts = [
    'Balaka',
    'Blantyre',
    'Chikwawa',
    'Chiradzulu',
    'Chitipa',
    'Dedza',
    'Dowa',
    'Karonga',
    'Kasungu',
    'Likoma',
    'Lilongwe',
    'Machinga',
    'Mangochi',
    'Mchinji',
    'Mzuzu',
    'Mulanje',
    'Mwanza',
    'Mzimba',
    'Neno',
    'Nkhata Bay',
    'Nkhotakota',
    'Nsanje',
    'Ntcheu',
    'Ntchisi',
    'Phalombe',
    'Rumphi',
    'Salima',
    'Thyolo',
    'Zomba',
  ];

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: theme.colorScheme.onSurface),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: theme.hintColor),
        border: InputBorder.none,
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.clear, color: Theme.of(context).hintColor),
          onPressed: () => query = '',
        )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back_rounded, color: Theme.of(context).colorScheme.onSurface),
      onPressed: () => close(context, ''),
    );
  }

  List<String> _getResults() => districts
      .where((d) => d.toLowerCase().contains(query.toLowerCase()))
      .toList();

  Widget _buildList(BuildContext context, List<String> results) {
    final theme = Theme.of(context);

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded, size: 48, color: theme.hintColor),
            const SizedBox(height: 12),
            Text(
              'No district found',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      itemCount: results.length,
      separatorBuilder: (_, __) => Divider(
        height: 1,
        indent: 56,
        color: theme.colorScheme.surfaceContainerHigh,
      ),
      itemBuilder: (_, index) {
        final district = results[index];

        return ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.location_on_rounded,
              size: 18,
              color: theme.colorScheme.onPrimary,
            ),
          ),
          title: query.isNotEmpty
              ? RichText(
                  text: TextSpan(
                    children: _highlightMatch(district, query, theme),
                  ),
                )
              : Text(district, style: theme.textTheme.bodyMedium),
          trailing: Icon(
            Icons.chevron_right_rounded,
            color: theme.hintColor,
            size: 20,
          ),
          onTap: () => close(context, district),
        );
      },
    );
  }

  List<TextSpan> _highlightMatch(String text, String query, ThemeData theme) {
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final start = lowerText.indexOf(lowerQuery);

    if (start == -1) {
      return [TextSpan(text: text, style: theme.textTheme.bodyMedium)];
    }

    final end = start + query.length;
    return [
      if (start > 0)
        TextSpan(text: text.substring(0, start), style: theme.textTheme.bodyMedium),
      TextSpan(
        text: text.substring(start, end),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
      if (end < text.length)
        TextSpan(text: text.substring(end), style: theme.textTheme.bodyMedium),
    ];
  }

  @override
  Widget buildResults(BuildContext context) => _buildList(context, _getResults());

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context, _getResults());
}
