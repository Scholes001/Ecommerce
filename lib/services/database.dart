import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future addUserDetails(Map<String, dynamic> userInforMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(userInforMap);
  }

  Future addAllProducts(Map<String, dynamic> userInforMap) async {
    return await FirebaseFirestore.instance
        .collection("Products")
        .add(userInforMap);
  }

  Future addProduct(
    Map<String, dynamic> userInforMap,
    String categoryname,
  ) async {
    return await FirebaseFirestore.instance
        .collection(categoryname)
        .add(userInforMap);
  }

  updateStatus(String id) async {
    return await FirebaseFirestore.instance.collection("Orders").doc(id).update(
      {"Status": "Delivered"},
    );
  }

  Future<Stream<QuerySnapshot>> getProducts(String category) async {
    return await FirebaseFirestore.instance.collection(category).snapshots();
  }

  Future<Stream<QuerySnapshot>> allOrders() async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .where("Status", isEqualTo: "On the way")
        .snapshots();
  }

  Future<Stream<QuerySnapshot>> getOrders(String email) async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .where("Email", isEqualTo: email)
        .snapshots();
  }

  Future orderDetails(Map<String, dynamic> userInforMap) async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .add(userInforMap);
  }

  Future<Map<String, dynamic>?> getUserDetails(String id) async {
    DocumentSnapshot doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .get();
    return doc.data() as Map<String, dynamic>?;
  }

  Future<QuerySnapshot> search(String UpdatedName) async {
    return await FirebaseFirestore.instance
        .collection("Products")
        .where(
          "SearchKey",
          isEqualTo: UpdatedName.substring(0, 1).toUpperCase(),
        )
        .get();
  }
}
