import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/glacier.dart';
import '../providers/glacier_provider.dart';

class GlacierFormScreen extends StatefulWidget {
  final Glacier? glacier;
  const GlacierFormScreen({super.key, this.glacier});

  @override
  GlacierFormScreenState createState() => GlacierFormScreenState();
}

class GlacierFormScreenState extends State<GlacierFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name, _location, _description;
  late double _height, _volume;

  @override
  void initState() {
    super.initState();
    _name = widget.glacier?.name ?? '';
    _location = widget.glacier?.location ?? '';
    _height = widget.glacier?.height ?? 0;
    _volume = widget.glacier?.volume ?? 0;
    _description = widget.glacier?.description ?? '';
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final glacier = Glacier(
        id: widget.glacier?.id,
        name: _name,
        location: _location,
        height: _height,
        volume: _volume,
        description: _description,
      );

      final provider = Provider.of<GlacierProvider>(context, listen: false);
      if (widget.glacier == null) {
        provider.addGlacier(glacier);
      } else {
        provider.updateGlacier(glacier);
      }

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.glacier == null ? 'Add Glacier' : 'Edit Glacier'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                onSaved: (v) => _name = v!,
              ),
              TextFormField(
                initialValue: _location,
                decoration: const InputDecoration(labelText: 'Location'),
                onSaved: (v) => _location = v!,
              ),
              TextFormField(
                initialValue: _height.toString(),
                decoration: const InputDecoration(labelText: 'Height (m)'),
                keyboardType: TextInputType.number,
                onSaved: (v) => _height = double.parse(v!),
              ),
              TextFormField(
                initialValue: _volume.toString(),
                decoration: const InputDecoration(labelText: 'Volume (km³)'),
                keyboardType: TextInputType.number,
                onSaved: (v) => _volume = double.parse(v!),
              ),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Description'),
                onSaved: (v) => _description = v!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}