class Student {
  final String fullName;
  final String filiere;
  const Student({required this.fullName, required this.filiere});
}

const List<Student> students = [
  Student(fullName: 'Sara', filiere: 'GINF'),
  Student(fullName: 'Omar', filiere: 'IA'),
  Student(fullName: 'Yassinee', filiere: 'ROC'),
  Student(fullName: 'Salma', filiere: 'IRSI'),
];
