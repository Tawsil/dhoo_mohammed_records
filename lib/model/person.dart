class Person {
  int? id;
  String name;
  String birthDate;
  String location;
  String status;
  String notes;

  Person({
    this.id,
    required this.name,
    required this.birthDate,
    required this.location,
    required this.status,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'birthDate': birthDate,
      'location': location,
      'status': status,
      'notes': notes,
    };
  }

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      id: map['id'],
      name: map['name'],
      birthDate: map['birthDate'],
      location: map['location'],
      status: map['status'],
      notes: map['notes'],
    );
  }
}