import 'package:assignmentapp/models/screen_data.dart';
import 'package:flutter/material.dart';

class CustomRadioWidget extends StatefulWidget {
  final List<Option> options;
  final ValueChanged<String> onChanged;
  const CustomRadioWidget({super.key, required this.onChanged, required this.options});

  @override
  State<CustomRadioWidget> createState() => _CustomRadioWidgetState();
}

class _CustomRadioWidgetState extends State<CustomRadioWidget> {

  String? _selectedValue;
  @override
  Widget build(BuildContext context) {
    return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widget.options.map((option){
          return Padding(
            padding: EdgeInsets.only(bottom:16),
            child: InkWell(
              onTap: (){
                setState(() {
                  _selectedValue = option.value;
                });
                widget.onChanged(option.value);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: EdgeInsets.all(16),
                //color: _selectedValue == option.value ? Colors.orange : Colors.transparent,
                decoration: BoxDecoration(border: Border.all(
                  color: _selectedValue == option.value ? Colors.orange : Colors.grey
                )),
                child:Row(
                  children: [
                    Container(
                      child:  _selectedValue == option.value ? const Icon(Icons.check_circle_outline, color: Colors.orange,) : Icon(Icons.circle_outlined),
                    ),
                    SizedBox(width: 12,),
                    Expanded(child: Text(option.text))
                  ],
                )

              ),
            ),
          );
        }).toList()

    );
  }
}
