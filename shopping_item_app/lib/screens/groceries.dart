import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/categories.dart';
import '../models/grocery_item.dart';
import 'additem.dart';

class Groceries extends StatefulWidget {
  const Groceries({super.key,required this.ontoggleTheme});

  final void Function(bool value) ontoggleTheme;
  @override
  State<Groceries> createState() => _GroceriesState();
}

class _GroceriesState extends State<Groceries> {
  List<GroceryItem> GroceryitemList = [];
  bool _isloading=true;
  String? _error;
  bool _isSwitched=false;

  void _addItem() async {
    final grociryitem = await Navigator.of(context).push<GroceryItem>(
      MaterialPageRoute(
        builder: (ctx) => const AddItem(),
      ),
    );
    if (grociryitem != null) {
      setState(() {
        GroceryitemList.add(grociryitem);
      });
    }
  }

  void _removeItem(final GroceryItem item) async {
    final index = GroceryitemList.indexOf(item);
    setState(() {
      GroceryitemList.remove(item);
    });
    final url = Uri.parse(
        'https://shopping-item-app-57caa-default-rtdb.firebaseio.com/list-item/${item.id}.json');
    final response = await http.delete(url);
    if(response.statusCode>=400){
      setState(() {
        GroceryitemList.insert(index, item);
      });
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: const Duration(seconds: 2,),
          behavior: SnackBarBehavior.floating,
          content:
          const Text(
            "serer error can't deleted",style: TextStyle(color: Colors.red),
          ),
        ),
      );
    }
  }


  @override
  void initState() {
    super.initState();
    _loadItem();
  }

  void _loadItem() async {
    final url = Uri.parse(
        'https://shopping-item-app-57caa-default-rtdb.firebaseio.com/list-item.json');
    final response = await http.get(url);
    if(response.body=='null'){
      setState(() {
        _isloading=false;
      });
    }
    if(response.statusCode>=400){
      setState(() {
        _error='Failed to fetch data. Please try again later.';
      });
    }

    final Map<String,dynamic> listData = json.decode(response.body);
    final List<GroceryItem> _loadedeItem = [];
    for (final item in listData.entries) {
      final category = categories.entries
          .firstWhere(
              (catitem) => catitem.value.category == item.value['category'])
          .value;
      _loadedeItem.add(
        GroceryItem(
          id: item.key,
          name: item.value['name'],
          quantity: item.value['quantity'],
          category: category,
        ),
      );
    }
    setState(() {
      _isloading=false;
      GroceryitemList = _loadedeItem;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content=const Center(
        child:Text("Your bucket is Empty.")
    );
    if(_isloading){
      content = const Center(
        child: CircularProgressIndicator(
          color: Colors.blue,
        ),
      );
    }

    if (GroceryitemList.isNotEmpty) {
      content = ListView.builder(
        itemCount: GroceryitemList.length,
        itemBuilder: (ctx, index) => Dismissible(
          onDismissed: (dissmissDirectiom) {
            _removeItem(GroceryitemList[index]);
          },
          key: ValueKey(GroceryitemList[index].id),
          child: ListTile(
            leading: Container(
              height: 24,
              width: 24,
              color: GroceryitemList[index].category.color,
            ),
            title: Text(GroceryitemList[index].name),
            trailing: Text(GroceryitemList[index].quantity.toString()),
          ),
        ),
        scrollDirection: Axis.vertical,
      );
    }

    if(_error!=null){
      content=const Center(child: Text('Failed to fetch data. Please try again later.'),);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Groceries",
          style: TextStyle(
            fontSize: 24,
          ),
        ),
        actions: [
          Switch(value: _isSwitched, onChanged: (value){
            setState(() {
              _isSwitched=value;
            });
            widget.ontoggleTheme(value);
          }),
          IconButton(
            onPressed: _addItem,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: content,
    );
  }
}
