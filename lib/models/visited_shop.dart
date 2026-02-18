class VisitedShop {
  final String name;
  final String date;

  VisitedShop({required this.name, required this.date});

  Map<String, dynamic> toJson() => {'name': name, 'date': date};

  factory VisitedShop.fromJson(Map<String, dynamic> json) =>
      VisitedShop(name: json['name'], date: json['date']);
}
