import 'package:flutter/material.dart';

import '../../app/theme/app_tokens.dart';
import '../../core/api/models/paged.dart';
import 'state_views.dart';

typedef PageFetcher<T> = Future<Paged<T>> Function(String? cursor);

/// Cursor-paged list with pull to refresh, infinite scroll and shared
/// loading / empty / error states.
class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    super.key,
    required this.fetchPage,
    required this.itemBuilder,
    this.emptyView = const EmptyView(),
    this.padding = const EdgeInsets.all(AppSpacing.s4),
    this.separator = const SizedBox(height: AppSpacing.s3),
  });

  final PageFetcher<T> fetchPage;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final Widget emptyView;
  final EdgeInsetsGeometry padding;
  final Widget separator;

  @override
  State<PagedListView<T>> createState() => _PagedListViewState<T>();
}

class _PagedListViewState<T> extends State<PagedListView<T>> {
  final List<T> _items = [];
  String? _cursor;
  bool _hasMore = true;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _loadMore();
  }

  Future<void> _refresh() async {
    setState(() {
      _items.clear();
      _cursor = null;
      _hasMore = true;
      _error = null;
    });
    await _loadMore();
  }

  Future<void> _loadMore() async {
    if (_loading || !_hasMore) return;
    setState(() => _loading = true);
    try {
      final page = await widget.fetchPage(_cursor);
      if (!mounted) return;
      setState(() {
        _items.addAll(page.items);
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _error = null;
      });
    } on Object catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  bool _onScroll(ScrollNotification n) {
    if (n.metrics.extentAfter < 400 && _error == null) _loadMore();
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      if (_error != null) return ErrorView(error: _error!, onRetry: _refresh);
      if (_loading || _hasMore) return const LoadingView();
      return RefreshIndicator(
        onRefresh: _refresh,
        child: _scrollable(widget.emptyView),
      );
    }
    return RefreshIndicator(
      onRefresh: _refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: ListView.separated(
          padding: widget.padding,
          itemCount: _items.length + 1,
          separatorBuilder: (_, _) => widget.separator,
          itemBuilder: (context, index) => index < _items.length
              ? widget.itemBuilder(context, _items[index])
              : _footer(),
        ),
      ),
    );
  }

  Widget _footer() {
    if (_error != null) return ErrorView(error: _error!, onRetry: _loadMore);
    if (_hasMore) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.s4),
        child: LoadingView(),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _scrollable(Widget child) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(height: constraints.maxHeight, child: child),
    ),
  );
}
