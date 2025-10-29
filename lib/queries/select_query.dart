import '../core/query.dart';
import '../clauses/from_clause.dart';
import '../clauses/where_clause.dart';

class SelectQuery implements Query {
  FromClause? _from;          
  WhereClause? _whereClause;  

  void from(String tableName) {
    _from = FromClause(tableName);
  }

  void where(String column, String operator, dynamic value) {
    _whereClause = WhereClause(column, operator, value);
  }

  @override
  String build() {
    if (_from == null) {
      throw StateError('FROM clause must be specified.');
    }

    String sql = 'SELECT * ${_from!.build()}';

    if (_whereClause != null) {
      sql += ' ${_whereClause!.build()}';
    }

    return sql;
  }
}
