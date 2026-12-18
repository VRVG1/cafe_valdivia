enum TipoBusqueda {
  nombre,
  email,
  telefono,
  costo,
  direccion,
  stock,
  unidadMedida,
  venta,
  fecha,
  pagado,
}

/// Estados por los que cicla el filtro de ventas.
///
/// [pendientes] corresponde a las ventas que todavía tienen saldo por cobrar.
enum FiltroVenta { todos, pagados, noPagados, pendientes }

extension FiltroVentaX on FiltroVenta {
  FiltroVenta get siguiente {
    return switch (this) {
      FiltroVenta.todos => FiltroVenta.pagados,
      FiltroVenta.pagados => FiltroVenta.noPagados,
      FiltroVenta.noPagados => FiltroVenta.pendientes,
      FiltroVenta.pendientes => FiltroVenta.todos,
    };
  }

  String get label {
    return switch (this) {
      FiltroVenta.todos => 'Todos',
      FiltroVenta.pagados => 'Pagados',
      FiltroVenta.noPagados => 'No pagados',
      FiltroVenta.pendientes => 'Pendientes',
    };
  }
}

class FiltroBusqueda {
  final String query;
  final Set<TipoBusqueda> filtrosActivos;
  final DateTime? fechaInicial;
  final DateTime? fechaFinal;
  final FiltroVenta filtroVenta;

  const FiltroBusqueda({
    this.query = '',
    this.filtrosActivos = const {TipoBusqueda.nombre},
    this.fechaInicial,
    this.fechaFinal,
    this.filtroVenta = FiltroVenta.todos,
  });

  /// Compatibilidad con los consumidores que solo distinguen pagado/no pagado.
  bool? get pagado {
    return switch (filtroVenta) {
      FiltroVenta.pagados => true,
      FiltroVenta.noPagados => false,
      FiltroVenta.todos || FiltroVenta.pendientes => null,
    };
  }

  FiltroBusqueda agregarFiltro(TipoBusqueda filtro) {
    final nuevoSet = Set<TipoBusqueda>.from(filtrosActivos)..add(filtro);
    return copyWith(filtrosActivos: nuevoSet);
  }

  FiltroBusqueda removerFiltro(TipoBusqueda filtro) {
    final nuevoSet = Set<TipoBusqueda>.from(filtrosActivos)..remove(filtro);
    return copyWith(filtrosActivos: nuevoSet);
  }

  FiltroBusqueda toggleFiltro(TipoBusqueda filtro) {
    final nuevoSet = Set<TipoBusqueda>.from(filtrosActivos);
    nuevoSet.contains(filtro) ? nuevoSet.remove(filtro) : nuevoSet.add(filtro);
    return copyWith(filtrosActivos: nuevoSet);
  }

  bool tieneFiltro(TipoBusqueda filtro) => filtrosActivos.contains(filtro);

  String getQuery() => query;

  String? get fechaInicialIso => fechaInicial != null
      ? '${fechaInicial!.year.toString().padLeft(4, '0')}-'
            '${fechaInicial!.month.toString().padLeft(2, '0')}-'
            '${fechaInicial!.day.toString().padLeft(2, '0')}T00:00:00.000Z'
      : null;

  String? get fechaFinalIso => fechaFinal != null
      ? '${fechaFinal!.year.toString().padLeft(4, '0')}-'
            '${fechaFinal!.month.toString().padLeft(2, '0')}-'
            '${fechaFinal!.day.toString().padLeft(2, '0')}T23:59:59.000Z'
      : null;

  FiltroBusqueda copyWith({
    String? query,
    Set<TipoBusqueda>? filtrosActivos,
    DateTime? fechaInicial,
    DateTime? fechaFinal,
    FiltroVenta? filtroVenta,
  }) {
    return FiltroBusqueda(
      query: query ?? this.query,
      filtrosActivos: filtrosActivos ?? this.filtrosActivos,
      fechaInicial: fechaInicial ?? this.fechaInicial,
      fechaFinal: fechaFinal ?? this.fechaFinal,
      filtroVenta: filtroVenta ?? this.filtroVenta,
    );
  }

  @override
  String toString() =>
      'FiltroBusqueda(query: $query, filtros: $filtrosActivos, fechaInicial: $fechaInicial, fechaFinal: $fechaFinal, filtroVenta: $filtroVenta)';
}
