class CartModel {
  CartModel({required this.data, required this.message, required this.status});
  bool status;
  String message;
  List? data;
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      data: json["data"],
      message: json["message"],
      status: json["status"],
    );
  }
}
