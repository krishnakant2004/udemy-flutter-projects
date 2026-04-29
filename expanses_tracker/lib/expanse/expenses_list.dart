import 'expanse.dart';

class ExpensesList{
   final expensexlist=[
     Expense(title: 'manali', amount: '22.3', date: DateTime.now(), category: 'Travel'),
     Expense(title: 'ladakh', amount: '21.3', date: DateTime.now(), category: 'shopping'),
     Expense(title: 'manali', amount: '24.3', date: DateTime.now(), category: 'leigture')
   ];
   List<Expense> get expensesList{
     return expensexlist;
   }
}