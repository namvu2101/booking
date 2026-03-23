import 'package:flutter/material.dart';
import 'package:new_app/screens/screen1.dart';

class Detail extends StatelessWidget {
  final String first_name;
  final Friend? info;
  Detail({super.key, required this.first_name, this.info});
  @override
  Widget build(BuildContext context) {
    Friend friend = Friend.getFriend(first_name);
    return Scaffold(
      appBar: AppBar(
        title: Text(first_name),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: Container(),
      ),
      body: Container(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomStatefulWidget(
              value: friend.first_name,
              title: 'First Name: ',
            ),
            CustomStatefulWidget(value: friend.last_name, title: 'Last Name: '),
            DetailState(age: friend.age),
          ],
        ),
      ),
    );
  }
}

class CustomStatefulWidget extends StatefulWidget {
  final String value;
  final String? title;
  const CustomStatefulWidget({super.key, required this.value, this.title});

  @override
  State<CustomStatefulWidget> createState() => _CustomStatefulWidgetState();
}

class _CustomStatefulWidgetState extends State<CustomStatefulWidget> {
  String inputValue = '';
  String label = '';
  bool isEditing = false;
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    inputValue = widget.value;
    label = '${widget.title} ${widget.value}';
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              Text(label),
              IconButton(
                icon: Icon(isEditing ? Icons.check : Icons.edit),
                onPressed: () {
                  setState(() {
                    if (isEditing) {
                      inputValue = controller.text;
                      label = '${widget.title} ${inputValue}';
                    } else {
                      controller.text = inputValue;
                    }
                    isEditing = !isEditing;
                  });
                },
              ),
            ],
          ),
          if (isEditing)
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Nhập tên"),
            ),
        ],
      ),
    );
  }
}

class DetailState extends StatefulWidget {
  final int age;
  const DetailState({super.key, required this.age});

  @override
  State<DetailState> createState() => _DetailStateState();
}

class _DetailStateState extends State<DetailState> {
  int count = 0;
  bool isEdit = false;
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    count = widget.age;
    controller = TextEditingController(text: count.toString());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Age: '),
            if (isEdit)
              SizedBox(
                width: 30,
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(isDense: true),
                  style: const TextStyle(fontSize: 14),
                ),
              )
            else
              Text('$count'),
            IconButton(
              icon: Icon(isEdit ? Icons.check : Icons.edit),
              onPressed: () {
                setState(() {
                  if (isEdit) {
                    count = int.tryParse(controller.text) ?? count;
                  } else {
                    controller.text = count.toString();
                  }
                  isEdit = !isEdit;
                });
              },
            ),
          ],
        ),
        if (!isEdit)
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.add_outlined),
                onPressed: () => setState(() => count++),
              ),
              IconButton(
                icon: const Icon(Icons.remove_outlined),
                onPressed: () => setState(() => count--),
              ),
            ],
          ),
      ],
    );
  }
}
