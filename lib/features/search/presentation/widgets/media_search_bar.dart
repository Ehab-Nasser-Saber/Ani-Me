import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/color/colors.dart';

/// REFACTOR: replaces AnimeSearchBar + MangaSearchBar (identical copies).
/// The bloc wiring moved out — this widget just debounces and reports the
/// query through [onQuery], so it works for any media type.
class MediaSearchBar extends StatefulWidget {
  const MediaSearchBar({
    super.key,
    required this.hintText,
    required this.onQuery,
  });

  final String hintText;

  /// Called (debounced) with the trimmed query; called with '' on clear.
  final ValueChanged<String> onQuery;

  @override
  State<MediaSearchBar> createState() => _MediaSearchBarState();
}

class _MediaSearchBarState extends State<MediaSearchBar> {
  final _textController = TextEditingController();
  Timer? _debounce;
  String _lastQuery = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _textController,
      cursorWidth: 1,
      textInputAction: TextInputAction.search,
      onChanged: _onChangeHandler,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: primaryColor),
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(),
          borderRadius: BorderRadius.circular(8),
        ),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: primaryColor,
        ),
        suffixIcon: GestureDetector(
          onTap: () {
            _debounce?.cancel();
            _textController.clear();
            _lastQuery = '';
            widget.onQuery('');
          },
          child: const Icon(
            Icons.clear_rounded,
            color: primaryColor,
          ),
        ),
        hintText: widget.hintText,
      ),
    );
  }

  void _onChangeHandler(String search) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      final query = search.trim();
      if (query == _lastQuery) return;
      _lastQuery = query;
      widget.onQuery(query);
    });
  }
}
