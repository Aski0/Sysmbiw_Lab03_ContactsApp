import 'package:flutter/material.dart';
import 'contact_details.dart';

class SingleContactInList extends StatelessWidget {
  final String _name;
  final CircleAvatar _photoWidget;
  final String _number;

  const SingleContactInList(
      this._name,
      this._photoWidget,
      this._number, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.red,
          width: 3.0,
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ListTile(
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ContactDetails(
                name: _name,
                photoWidget: _photoWidget,
                number: _number,
              ),
            ),
          );
        },
        leading: _photoWidget,
        title: Text(
          _name,
          style: const TextStyle(
            fontFamily: 'Condiment',
            fontSize: 24.0,
          ),
        ),
        subtitle: Text(
          _number,
          style: const TextStyle(
            fontFamily: 'Condiment',
            fontSize: 18.0,
          ),
        ),
      ),
    );
  }
}