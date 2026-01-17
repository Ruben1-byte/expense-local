class Expense {
  int? id; 
  String judul;
  int nominal;
  String jenis;
  String tanggal;

  Expense({
    this.id,
    required this.judul,
    required this.nominal,
    required this.jenis,
    required this.tanggal,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'nominal': nominal,
      'jenis': jenis,
      'tanggal': tanggal,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'], // int
      judul: map['judul'],
      nominal: map['nominal'],
      jenis: map['jenis'],
      tanggal: map['tanggal'],
    );
  }
}