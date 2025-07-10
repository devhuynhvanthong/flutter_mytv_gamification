import 'package:flutter/foundation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

base class BasePagingState<PageKeyType, ItemType>
    extends PagingStateBase<PageKeyType, ItemType>
    implements PagingState<PageKeyType, ItemType> {
  final bool isModify;

  BasePagingState({
    super.pages,
    super.keys,
    super.error,
    super.hasNextPage,
    super.isLoading,
    this.isModify = false,
  });

  @override
  BasePagingState<PageKeyType, ItemType> copyWith({
    Defaulted<List<List<ItemType>>?>? pages = const Omit(),
    Defaulted<List<PageKeyType>?>? keys = const Omit(),
    Defaulted<Object?>? error = const Omit(),
    Defaulted<bool>? hasNextPage = const Omit(),
    Defaulted<bool>? isLoading = const Omit(),
    Defaulted<bool>? isModify = const Omit(),
  }) =>
      BasePagingState(
        pages: pages is Omit ? this.pages : pages as List<List<ItemType>>?,
        keys: keys is Omit ? this.keys : keys as List<PageKeyType>?,
        error: error is Omit ? this.error : error as Object?,
        hasNextPage:
            hasNextPage is Omit ? this.hasNextPage : hasNextPage as bool,
        isLoading: isLoading is Omit ? this.isLoading : isLoading as bool,
        isModify: isModify is Omit ? this.isModify : isModify as bool,
      );

  @override
  BasePagingState<PageKeyType, ItemType> reset() => BasePagingState(
        pages: null,
        keys: null,
        error: null,
        hasNextPage: true,
        isLoading: false,
        isModify: false,
      );

  @override
  String toString() => '${objectRuntimeType(this, 'ModifiedPagingState')}'
      '(pages: $pages, keys: $keys, error: $error, hasNextPage: $hasNextPage, '
      'isLoading: $isLoading, isModify: $isModify)';

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BasePagingState<PageKeyType, ItemType> &&
            super == other &&
            other.isModify == isModify);
  }

  @override
  int get hashCode => Object.hash(
        super.hashCode,
        isModify,
      );
}
