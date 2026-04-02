import 'package:api_test_app/controller/prodect_controller.dart';
import 'package:api_test_app/view/prodect_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeScreen extends StatelessWidget {
  final controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Discover",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: controller.SearchingDatas,
              decoration: InputDecoration(
                hintText: "Search products",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: 0),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: Obx(() {

              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.hasError.value) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error, size: 50, color: Colors.red),
                      SizedBox(height: 10),
                      Text("Something went wrong"),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: controller.fetchProducts,
                        child: Text("Retry"),
                      )
                    ],
                  ),
                );
              }

              return ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.symmetric(horizontal: 12),
                itemCount: controller.productList.length + 1,
                itemBuilder: (context, index) {

                  if (index == controller.productList.length) {
                    return controller.isBottomLoading.value
                        ? Padding(
                            padding: const EdgeInsets.all(10),
                            child: Center(
                                child: CircularProgressIndicator()),
                          )
                        : SizedBox();
                  }

                  final product = controller.productList[index];

                  return GestureDetector(
                    onTap: () {
                      Get.to(() =>
                          ProductDetailScreen(product: product));
                    },

                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 5,
                            color: Colors.grey.shade300,
                          )
                        ],
                      ),

                      child: Row(
                        children: [

                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              product.thumbnail,
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                Text(
                                  product.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  "₹ ${product.price}",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 16),
                                    SizedBox(width: 4),
                                    Text("${product.rating}"),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          Icon(Icons.arrow_forward_ios, size: 16)
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
