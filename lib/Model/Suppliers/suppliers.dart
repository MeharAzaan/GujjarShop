class SuppliersData {
  final String name;
  final String phonenNo;
  final String item;
  final String pendingDues;

  SuppliersData({
    required this.name,
    required this.phonenNo,
    required this.item,
    required this.pendingDues,
  });

  static List<SuppliersData> dummySuppliers = [
    SuppliersData(
      name: "Global Tech Solutions",
      phonenNo: "+1 555-0101",
      item: "Graphic Cards",
      pendingDues: "1,200.00",
    ),
    SuppliersData(
      name: "Office Essentials Inc.",
      phonenNo: "+1 555-0102",
      item: "Ergonomic Chairs",
      pendingDues: "450.50",
    ),
    SuppliersData(
      name: "Precision Logistics",
      phonenNo: "+1 555-0103",
      item: "Packaging Material",
      pendingDues: "0.00",
    ),
    SuppliersData(
      name: "Creative Media Group",
      phonenNo: "+1 555-0104",
      item: "Advertising Boards",
      pendingDues: "2,100.00",
    ),
    SuppliersData(
      name: "Smart Warehousing",
      phonenNo: "+1 555-0105",
      item: "Inventory Software",
      pendingDues: "85.00",
    ),
  ];
}