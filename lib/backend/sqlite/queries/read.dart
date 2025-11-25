import '/backend/sqlite/queries/sqlite_row.dart';
import 'package:sqflite/sqflite.dart';

Future<List<T>> _readQuery<T>(
    Database database,
    String query,
    T Function(Map<String, dynamic>) create,
    ) =>
    database.rawQuery(query).then((r) => r.map((e) => create(e)).toList());

/// BEGIN LOGINQUERY
Future<List<LoginQueryRow>> performLoginQuery(
    Database database, {
      String? usuario,
      String? clave,
    }) {
  final query = '''
SELECT * FROM usuario WHERE nombre_usuario = '${usuario}' AND clave = '${clave}';
''';
  return _readQuery(database, query, (d) => LoginQueryRow(d));
}

class LoginQueryRow extends SqliteRow {
  LoginQueryRow(Map<String, dynamic> data) : super(data);

  int get idUsuario => data['id_usuario'] as int;
  String get nombreUsuario => data['nombre_usuario'] as String;
  String get clave => data['clave'] as String;
}
/// END LOGINQUERY

/// BEGIN EXISTINGUSER
Future<List<ExistingUserRow>> performExistingUser(
    Database database, {
      String? nombre,
    }) {
  final query = '''
SELECT nombre_usuario FROM usuario WHERE nombre_usuario = '${nombre}';
''';
  return _readQuery(database, query, (d) => ExistingUserRow(d));
}

class ExistingUserRow extends SqliteRow {
  ExistingUserRow(Map<String, dynamic> data) : super(data);

  String get nombreUsuario => data['nombre_usuario'] as String;
}
/// END EXISTINGUSER

/// BEGIN GOALS
Future<List<GoalsRow>> performGoals(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT * FROM metas WHERE id_usuario = ${idUsuario};
''';
  return _readQuery(database, query, (d) => GoalsRow(d));
}

class GoalsRow extends SqliteRow {
  GoalsRow(Map<String, dynamic> data) : super(data);

  int get idUsuario => data['id_usuario'] as int;
  int get idMeta => data['id_meta'] as int;
  String get nombreMeta => data['nombre_meta'] as String;
  int get cantidadObjetivoCop => data['cantidad_objetivo_cop'] as int;
  int get cantidadAhorradaCop => data['cantidad_ahorrada_cop'] as int;
  DateTime get fechaInicio => DateTime.parse(data['fecha_inicio'] as String);
  DateTime get fechaFin => DateTime.parse(data['fecha_fin'] as String);
  String get estado => data['estado'] as String;
}
/// END GOALS

/// BEGIN EXPENSESCATEGORY
Future<List<ExpensesCategoryRow>> performExpensesCategory(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT nombre_personalizado 
FROM categorias_gastos
WHERE id_usuario = ${idUsuario} OR id_usuario IS NULL;
''';
  return _readQuery(database, query, (d) => ExpensesCategoryRow(d));
}

class ExpensesCategoryRow extends SqliteRow {
  ExpensesCategoryRow(Map<String, dynamic> data) : super(data);

  int get idCategoriaPersonalizadaGastos =>
      data['id_categoria_personalizada_gastos'] as int;
  String get nombrePersonalizado => data['nombre_personalizado'] as String;
  int get idUsuario => data['id_usuario'] as int;
}
/// END EXPENSESCATEGORY

/// BEGIN INCOMECATEGORY
Future<List<IncomeCategoryRow>> performIncomeCategory(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT nombre_personalizado 
FROM categorias_ingresos
WHERE id_usuario = ${idUsuario} OR id_usuario IS NULL;
''';
  return _readQuery(database, query, (d) => IncomeCategoryRow(d));
}

class IncomeCategoryRow extends SqliteRow {
  IncomeCategoryRow(Map<String, dynamic> data) : super(data);

  int? get idCategoriaPersonalizadaIngresos =>
      data['id_categoria_personalizada_ingresos'] as int?;
  String get nombrePersonalizado => data['nombre_personalizado'] as String;
  int? get idUsuario => data['id_usuario'] as int?;
}
/// END INCOMECATEGORY

/// BEGIN INCOMEDATES
Future<List<IncomeDatesRow>> performIncomeDates(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT *
FROM ingresos
WHERE id_usuario = ${idUsuario}
ORDER BY fecha DESC;
''';
  return _readQuery(database, query, (d) => IncomeDatesRow(d));
}

class IncomeDatesRow extends SqliteRow {
  IncomeDatesRow(Map<String, dynamic> data) : super(data);

  int get idIngreso => data['id_ingreso'] as int;
  String? get idUsuario => data['id_usuario'] as String?;
  String get categoria => data['categoria'] as String;
  DateTime get fecha => DateTime.parse(data['fecha'] as String);
  int get cantidadCop => data['cantidad_cop'] as int;
}
/// END INCOMEDATES

/// BEGIN EXPENSESDATES
Future<List<ExpensesDatesRow>> performExpensesDates(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT *
FROM gastos
WHERE id_usuario = ${idUsuario}
ORDER BY fecha DESC;
''';
  return _readQuery(database, query, (d) => ExpensesDatesRow(d));
}

class ExpensesDatesRow extends SqliteRow {
  ExpensesDatesRow(Map<String, dynamic> data) : super(data);

  int get idGasto => data['id_gasto'] as int;
  String? get idUsuario => data['id_usuario'] as String?;
  String get categoria => data['categoria'] as String;
  DateTime get fecha => DateTime.parse(data['fecha'] as String);
  int get cantidadCop => data['cantidad_cop'] as int;
}
/// END EXPENSESDATES

/// BEGIN INCOMESUMA
Future<List<IncomeSumaRow>> performIncomeSuma(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT SUM(cantidad_cop) AS total_ingresos FROM ingresos WHERE id_usuario = ${idUsuario};
''';
  return _readQuery(database, query, (d) => IncomeSumaRow(d));
}

class IncomeSumaRow extends SqliteRow {
  IncomeSumaRow(Map<String, dynamic> data) : super(data);

  int get totalIngresos => (data['total_ingresos'] ?? 0) as int;
}
/// END INCOMESUMA

/// BEGIN EXPENSESSUMA
Future<List<ExpensesSumaRow>> performExpensesSuma(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT SUM(cantidad_cop) AS total_gastos FROM gastos WHERE id_usuario = ${idUsuario};
''';
  return _readQuery(database, query, (d) => ExpensesSumaRow(d));
}

class ExpensesSumaRow extends SqliteRow {
  ExpensesSumaRow(Map<String, dynamic> data) : super(data);

  int get totalGastos => (data['total_gastos'] ?? 0) as int;
}
/// END EXPENSESSUMA

/// BEGIN GOALSSUMA
Future<List<GoalsSumaRow>> performGoalsSuma(
    Database database, {
      int? idUsuario,
    }) {
  final query = '''
SELECT IFNULL(SUM(cantidad_ahorrada_cop), 0) AS total_ahorrado
FROM metas
WHERE id_usuario = ${idUsuario};
''';
  return _readQuery(database, query, (d) => GoalsSumaRow(d));
}

class GoalsSumaRow extends SqliteRow {
  GoalsSumaRow(Map<String, dynamic> data) : super(data);

  int get totalAhorrado => data['total_ahorrado'] as int;
}
/// END GOALSSUMA

/// BEGIN INGRESOSFILTER
Future<List<IngresosFilterRow>> performIngresosFilter(
    Database database, {
      int? idUsuario,
      DateTime? fechaDesde,
      DateTime? fechaHasta,
      String? tipoDato,
      required List<String> categorias,
    }) {
  String categoriasQuery = '';
  if (categorias.isNotEmpty) {
    final categoriasList = categorias.map((c) => "'$c'").join(', ');
    categoriasQuery = 'AND categoria IN ($categoriasList)';
  }

  final query = '''
SELECT *
FROM ingresos
WHERE id_usuario = ${idUsuario}
  $categoriasQuery
  AND fecha BETWEEN '${fechaDesde}' AND '${fechaHasta}'
  AND (
    '${tipoDato}' = 'Ingresos'
    OR '${tipoDato}' = 'Gastos e ingresos'
  )
ORDER BY fecha DESC;
''';
  return _readQuery(database, query, (d) => IngresosFilterRow(d));
}

class IngresosFilterRow extends SqliteRow {
  IngresosFilterRow(Map<String, dynamic> data) : super(data);

  int get idUsuario => data['id_usuario'] as int;
  String get categoria => data['categoria'] as String;
  DateTime get fecha => DateTime.parse(data['fecha'] as String);
  int get cantidadCop => data['cantidad_cop'] as int;
}
/// END INGRESOSFILTER

/// BEGIN EXPENSESFILTER
Future<List<ExpensesFilterRow>> performExpensesFilter(
    Database database, {
      int? idUsuario,
      DateTime? fechaDesde,
      DateTime? fechaHasta,
      String? tipoDato,
      required List<String> categorias,
    }) {
  String categoriasQuery = '';
  if (categorias.isNotEmpty) {
    final categoriasList = categorias.map((c) => "'$c'").join(', ');
    categoriasQuery = 'AND categoria IN ($categoriasList)';
  }

  final query = '''
SELECT *
FROM gastos
WHERE id_usuario = ${idUsuario}
  $categoriasQuery
  AND fecha BETWEEN '${fechaDesde}' AND '${fechaHasta}'
  AND (
    '${tipoDato}' = 'Gastos'
    OR '${tipoDato}' = 'Gastos e ingresos'
  )
ORDER BY fecha DESC;
''';
  return _readQuery(database, query, (d) => ExpensesFilterRow(d));
}

class ExpensesFilterRow extends SqliteRow {
  ExpensesFilterRow(Map<String, dynamic> data) : super(data);

  int get idUsuario => data['id_usuario'] as int;
  String get categoria => data['categoria'] as String;
  DateTime get fecha => DateTime.parse(data['fecha'] as String);
  int get cantidadCop => data['cantidad_cop'] as int;
}
/// END EXPENSESFILTER
