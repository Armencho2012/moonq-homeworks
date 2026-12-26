import 'package:material_ui/material_ui.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/widgets/error_view.dart';
import 'package:recipes/widgets/loading_screen.dart';
import 'package:recipes/widgets/recipe_card.dart';

class RecipesScreen extends StatefulWidget {
  final TextEditingController searchController;
  final RecipeRepository repository;
  final void Function([String? query]) onSearch;
  final String Function(Object?) errorMessage;
  final String? sortBy;
  final String? sortOrder;

  const RecipesScreen({
    super.key,
    required this.searchController,
    required this.repository,
    required this.onSearch,
    required this.errorMessage,
    this.sortBy,
    this.sortOrder,
  });

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  static const int _pageSize = 10;
  final ScrollController _scrollController = ScrollController();
  final List<Recipe> _recipes = [];
  bool _isLoading = false;
  bool _hasMore = true;
  bool _initialLoading = true;
  Object? _error;
  int _requestId = 0;
  final Set<String> _requestedPages = {};

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadFirstPage();
  }

  @override
  void didUpdateWidget(covariant RecipesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sortBy != widget.sortBy ||
        oldWidget.sortOrder != widget.sortOrder ||
        oldWidget.searchController.text != widget.searchController.text) {
      _loadFirstPage();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels <
        _scrollController.position.maxScrollExtent - 300) {
      return;
    }
    _loadMore();
  }

  Future<void> _loadFirstPage() async {
    _requestId++;
    final requestId = _requestId;
    _requestedPages.clear();
    setState(() {
      _isLoading = true;
      _initialLoading = true;
      _error = null;
      _recipes.clear();
      _hasMore = true;
    });
    await _loadPage(reset: true, requestId: requestId);
  }

  Future<void> _loadPage({bool reset = false, int? requestId}) async {
    if (_isLoading && !reset) return;
    if (!_hasMore && !reset) return;
    final activeRequestId = requestId ?? _requestId;
    final query = widget.searchController.text.trim();
    final skip = reset ? 0 : _recipes.length;
    final pageKey = '$query|${widget.sortBy}|${widget.sortOrder}|$skip';
    if (_requestedPages.contains(pageKey)) return;
    _requestedPages.add(pageKey);
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final page = query.isEmpty
          ? await widget.repository.fetchRecipesPage(
              limit: _pageSize,
              skip: skip,
              sortBy: widget.sortBy,
              order: widget.sortOrder,
            )
          : await widget.repository.searchRecipesPage(
              query,
              limit: _pageSize,
              skip: skip,
              sortBy: widget.sortBy,
              order: widget.sortOrder,
            );
      if (!mounted || activeRequestId != _requestId) return;
      setState(() {
        if (reset) _recipes.clear();
        _recipes.addAll(page.recipes);
        _hasMore = _recipes.length < page.total;
        _initialLoading = false;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted || activeRequestId != _requestId) return;
      _requestedPages.remove(pageKey);
      setState(() {
        _error = error;
        _initialLoading = false;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading || !_hasMore) return;
    await _loadPage();
  }

  void _search([String? query]) {
    final nextQuery = query ?? widget.searchController.text;
    widget.searchController.text = nextQuery;
    widget.onSearch(nextQuery);
    _loadFirstPage();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: TextField(
            controller: widget.searchController,
            onSubmitted: _search,
            decoration: InputDecoration(
              hintText: 'Որոնել բաղադրատոմս',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  widget.searchController.clear();
                  _search('');
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
        Expanded(
          child: _initialLoading
              ? const LoadingScreen()
              : _error != null
              ? ErrorView(
                  message: widget.errorMessage(_error),
                  onRetry: _loadFirstPage,
                )
              : _recipes.isEmpty
              ? const Center(child: Text('Ոչինչ չի գտնվել'))
              : GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: .78,
                  ),
                  itemCount: _recipes.length + (_isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _recipes.length) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    return RecipeCard(recipe: _recipes[index]);
                  },
                ),
        ),
      ],
    );
  }
}
