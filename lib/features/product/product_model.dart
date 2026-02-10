class ProductModel {
    final String name;
    final String image;
    final double price;
    final String description;

    ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.description,


    });
}

List<ProductModel> demoProducts = [
    ProductModel(
        name: "سماعات لاسلكيه",
        image: "assets/images/photo1.jpg",
        price: 150.0,
        description: "سماعات بجوده صوت عاليه وشحن سريع.",

    ),
    ProductModel(
        name: "شاحن متنقل",
        image: "assets/images/photo3.jpg",
        price: 65.0,
        description: " شاحن متنقل بتصميم انيق وسعه عاليه يتيح لك شحن اجهزتك في اي مكان خفيف الوزن مناسب للسفر والاستخدام اليومي.",

    ),
    ProductModel(
        name: "سماعه لاسلكيه",
        image: "assets/images/photo4.jpg",
        price: 90.0,
        description: "سماعه اذن لاسلكيه توفر صوت نقي وعزل ممتاز , تدعم البلوتوث",

    ),
    ProductModel(
        name: "ساعه ذكيه",
        image: "assets/images/photo2.jpg",
        price: 187.0,
        description: "ساعه ذكيه تتابع صحتك ونشاطك وتوصل لك اشعارات بسهوله.",


    ),

    

];