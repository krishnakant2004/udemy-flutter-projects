import '../expanse/expanse.dart';


class ExpenseBucket{
  double collectedAmount=0;
  Category category;
  ExpenseBucket(this.category);
  addAmount(double val){
    collectedAmount+=val;
  }
  get totalAmount{
    return collectedAmount;
  }
  void removeAmount(double val){
    collectedAmount-=val;
  }
}