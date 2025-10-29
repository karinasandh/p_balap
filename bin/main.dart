
import '../lib/queries/select_query.dart';

void main() {
  print("SQL Query Builder – Week 1: Polymorphism & Abstraction");
  print("===========================================");

  var query = SelectQuery();
  query.from("users");
  query.where("age", ">", 19);

  print("Generated SQL: ${query.build()}");
}
