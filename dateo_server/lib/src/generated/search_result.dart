/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class SearchResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SearchResult._({
    required this.productoNombre,
    required this.tiendaNombre,
    required this.precio,
    required this.productoId,
  });

  factory SearchResult({
    required String productoNombre,
    required String tiendaNombre,
    required int precio,
    required String productoId,
  }) = _SearchResultImpl;

  factory SearchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SearchResult(
      productoNombre: jsonSerialization['productoNombre'] as String,
      tiendaNombre: jsonSerialization['tiendaNombre'] as String,
      precio: jsonSerialization['precio'] as int,
      productoId: jsonSerialization['productoId'] as String,
    );
  }

  String productoNombre;

  String tiendaNombre;

  int precio;

  String productoId;

  /// Returns a shallow copy of this [SearchResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SearchResult copyWith({
    String? productoNombre,
    String? tiendaNombre,
    int? precio,
    String? productoId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'productoNombre': productoNombre,
      'tiendaNombre': tiendaNombre,
      'precio': precio,
      'productoId': productoId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'productoNombre': productoNombre,
      'tiendaNombre': tiendaNombre,
      'precio': precio,
      'productoId': productoId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SearchResultImpl extends SearchResult {
  _SearchResultImpl({
    required String productoNombre,
    required String tiendaNombre,
    required int precio,
    required String productoId,
  }) : super._(
          productoNombre: productoNombre,
          tiendaNombre: tiendaNombre,
          precio: precio,
          productoId: productoId,
        );

  /// Returns a shallow copy of this [SearchResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SearchResult copyWith({
    String? productoNombre,
    String? tiendaNombre,
    int? precio,
    String? productoId,
  }) {
    return SearchResult(
      productoNombre: productoNombre ?? this.productoNombre,
      tiendaNombre: tiendaNombre ?? this.tiendaNombre,
      precio: precio ?? this.precio,
      productoId: productoId ?? this.productoId,
    );
  }
}
