import 'package:flutter/material.dart';
import 'package:ui_training_app/models/address.dart';
import 'package:ui_training_app/models/contact_info.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool _notifications = false;
  String _gender = 'M';

  final List<ContactInfo> _contactInfo = <ContactInfo>[
    ContactInfo(title: 'Home', number: '059-272-6796'),
    ContactInfo(title: 'Work', number: '059-362-9356'),
    ContactInfo(title: 'Hub', number: '056-707-7653'),
  ];

  final List<Address> _addresses = <Address>[
    const Address(id: 1, name: 'Gaza'),
    const Address(id: 2, name: 'Rafah'),
    const Address(id: 3, name: 'Jabalia'),
    const Address(id: 4, name: 'Al_Borayj'),
  ];

  int? _selectedAddress;
  late TextEditingController _tagTextController;

  final List<String> _tags = <String>[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tagTextController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tagTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Notifications'),
          subtitle: const Text('Enabled/Disabled Notifications'),
          value: _notifications,
          onChanged: (bool value) {
            setState(() {
              _notifications = value;
            });
          },
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        RadioListTile<String>(
          title: const Text('Male'),
          contentPadding: EdgeInsets.zero,
          value: 'M',
          groupValue: _gender,
          onChanged: (String? value) {
            if (value != null) {
              setState(() {
                _gender = value;
              });
            }
          },
        ),
        RadioListTile<String>(
          title: const Text('Female'),
          contentPadding: EdgeInsets.zero,
          value: 'F',
          groupValue: _gender,
          onChanged: (String? value) {
            if (value != null) {
              setState(() {
                _gender = value;
              });
            }
          },
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Mobiles',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          itemCount: _contactInfo.length,
          itemBuilder: (context, index) {
            return CheckboxListTile(
              title: Text(_contactInfo[index].title),
              subtitle: Text(_contactInfo[index].number),
              value: _contactInfo[index].selected,
              onChanged: (bool? value) {
                if (value != null) {
                  setState(() {
                    _contactInfo[index].selected = value;
                  });
                }
              },
            );
          },
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Address',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        DropdownButton(
          isExpanded: true,
          hint: const Text('Select Address'),
          onTap: () {},
          onChanged: (int? value) {
            if (value != null) {
              setState(() {
                _selectedAddress = value;
              });
            };
          },
          value: _selectedAddress,
          items: _addresses.map((e) {
            return DropdownMenuItem(
              value: e.id,
              child: Text(e.name),
            );
          }).toList(),
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Tags',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextField(
          controller: _tagTextController,
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            hintText: 'Enter tag name',
            suffixIcon: IconButton(
              onPressed: () => addTag(),
              icon: const Icon(Icons.save),
            ),
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 0,
          crossAxisAlignment: WrapCrossAlignment.center,
          runAlignment: WrapAlignment.center,
          children: _tags
              .map(
                (tag) => Chip(
                  backgroundColor: Colors.white,
                  elevation: 5,
                  label: Text(tag),
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                  deleteIcon: const Icon(Icons.close),
                  deleteIconColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(
                      width: 1,
                      color: Colors.blue,
                    ),
                  ),
                  avatar: const Icon(
                    Icons.tag,
                    size: 18,
                    color: Colors.blue,
                  ),
                  onDeleted: () => deleteTag(targetTag: tag),
                ),
              )
              .toList(),
        )
      ],
    );
  }

  void deleteTag({required String targetTag}) {
    setState(() {
      bool deleted = _tags.remove(targetTag);
      if(deleted){}
    });
  }

  void addTag() {
    if (_tagTextController.text.isNotEmpty) {
      setState(() {
        _tags.add(_tagTextController.text);
        _tagTextController.text = '';
      });
    }
  }
}
