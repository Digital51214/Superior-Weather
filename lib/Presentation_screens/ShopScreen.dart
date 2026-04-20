import 'package:flutter/material.dart';
import '../Widgets/Background.dart';

class Shopscreen extends StatefulWidget {
  const Shopscreen({super.key});

  @override
  State<Shopscreen> createState() => _ShopscreenState();
}

class _ShopscreenState extends State<Shopscreen> {
  final List<Map<String, String>> products = [
    {
      "image": "assets/images/shoes.png",
      "title": "Storm Chaser Pro\nHoodie",
      "price": "\$54.99",
    },
    {
      "image": "assets/images/airbods.png",
      "title": "Storm Chaser Pro\nHoodie",
      "price": "\$54.99",
    },
    {
      "image": "assets/images/shoes.png",
      "title": "Storm Chaser Pro\nHoodie",
      "price": "\$54.99",
    },
    {
      "image": "assets/images/airbods.png",
      "title": "Storm Chaser Pro\nHoodie",
      "price": "\$54.99",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Background(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.05),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: h * 0.03),

                  /// top logo row
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      "assets/images/logo.png",
                      width: w*0.3,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: h * 0.034),

                  /// featured product card
                  _buildFeaturedCard(w, h),

                  SizedBox(height: h * 0.025),

                  /// products grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: h * 0.015,
                      crossAxisSpacing: w * 0.03,
                      childAspectRatio: 0.82,
                    ),
                    itemBuilder: (context, index) {
                      return _buildProductCard(
                        w,
                        h,
                        image: products[index]["image"]!,
                        title: products[index]["title"]!,
                        price: products[index]["price"]!,
                      );
                    },
                  ),

                  SizedBox(height: h * 0.04),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedCard(double w, double h) {
    return Container(
      width: double.infinity,
      height: h*0.133,
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.05,
        vertical: h * 0.025,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2D3142).withOpacity(0.70),
        borderRadius: BorderRadius.circular(w * 0.06),
      ),
      child: Row(
        children: [
          Container(
            width: w * 0.18,
            height: w * 0.22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(w * 0.03),
              image: const DecorationImage(
                image: AssetImage("assets/images/bag.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: w * 0.05),
          Expanded(
            child: Text(
              "Storm Chaser\nPro Hoodie",
              style: TextStyle(
                color: Colors.white,
                fontSize: w * 0.04,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
          ),
          SizedBox(width: w * 0.02),
          Text(
            "\$54.99",
            style: TextStyle(
              color: const Color(0xFFF8F000),
              fontSize: w * 0.055,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(
      double w,
      double h, {
        required String image,
        required String title,
        required String price,
      }) {
    return Container(
      padding: EdgeInsets.all(w * 0.025),
      decoration: BoxDecoration(
        color: const Color(0xFF4A4E63).withOpacity(0.60),
        borderRadius: BorderRadius.circular(w * 0.05),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: h * 0.115,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(w * 0.04),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: h * 0.012),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: w * 0.022,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                  ),
                ),
              ),
              SizedBox(width: w * 0.015),
              Padding(
                padding: EdgeInsets.only(top: h * 0.005),
                child: Text(
                  price,
                  style: TextStyle(
                    color: const Color(0xFFF8F000),
                    fontSize: w * 0.03,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: h*0.047,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF98E4BC),
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(w * 0.08),
                ),
              ),
              child: Text(
                "Buy Now",
                style: TextStyle(
                  fontSize: w * 0.042,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}