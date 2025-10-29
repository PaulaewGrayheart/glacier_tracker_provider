class Glacier {
  int? id;
  String name;
  String location;
  double height;
  double volume;
  String description;

  Glacier({
    this.id,
    required this.name,
    required this.location,
    required this.height,
    required this.volume,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'height': height,
      'volume': volume,
      'description': description,
    };
  }

  factory Glacier.fromMap(Map<String, dynamic> map) {
    return Glacier(
      id: map['id'],
      name: map['name'],
      location: map['location'],
      height: map['height'],
      volume: map['volume'],
      description: map['description'],
    );
  }
}