enum EnumUnits {
  gr(name: "g"),
  lb(name: "lb"),
  kg(name: "kg"),
  pqt(name: "Pqt"),
  saco(name: "Saco");

  const EnumUnits({required this.name});

  final String name;
}
