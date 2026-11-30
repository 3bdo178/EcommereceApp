class ProductModel {
  ProductModel({
    required this.data,
    required this.message,
    required this.status,
  });
  bool status;
  String message;
  List data;
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      data: json["data"],
      message: json["message"],
      status: json["status"],
    );
  }
}
