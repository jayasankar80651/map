import 'dart:io';
void main(){
  Map<String,double> expenses={
    "monday":3000.00,
    "tuesday":2500.00,
    "wednesday":1500.00
  };
  print(expenses);
  print(expenses.keys);
  print(expenses.values);
  print(expenses.isEmpty);
  print(expenses.isNotEmpty);
  print(expenses.length);


  expenses["thursday"]=1000.00;
  print(expenses);

  expenses["monday"]=3500.00;
  print(expenses);

  expenses.addAll({"friday":2000,"saturday":4500});
  print(expenses);

  print(expenses.keys.toList());
  print(expenses.values.toList());

  print(expenses.containsKey('sunday'));
  print(expenses.containsKey('monday'));

  print(expenses.containsValue(2000));

  expenses.removeWhere((keys,value)=>value<2000);
  print(expenses);
  for (var entry in expenses.entries){
    print('${entry.key}:${entry.value}');
  }
  expenses.clear();
  print(expenses);
}