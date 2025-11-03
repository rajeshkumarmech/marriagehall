import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/Home/Descriptionscreen.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Item {
  final String title;
  final String subtitle;
  final double rating;
  final String price;
  final String rightCornerImageUrl;
  final String address;
  final String desc;

  Item({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.price,
    required this.rightCornerImageUrl,
    required this.address,
    required this.desc,
  });
}

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final List<String> categories = ['All', 'Recommended', 'Trending', 'Popular'];
  String selectedCategory = 'All';

  final List<Item> allItems = [
    Item(
      title: 'Mani Mahal Wedding Hall',
      subtitle: 'Recommended',
      rating: 4.5,
      price: '\$20',
      rightCornerImageUrl: 'assets/MarriageHall_1.jpg',
      address: '803/3B, Veeriyampalayam Road,Coimbatore - 641048.',
      desc:
          "Description is the mode for transmitting a mental image of the particulars of a story. Together with dialogue, narration, exposition, and summarization, it is one of the most widely recognized of the fiction-writing modes",
    ),
    Item(
      title: 'Kayal Marriage Hall',
      subtitle: 'Trending',
      rating: 4.0,
      price: '\$35',
      rightCornerImageUrl: 'assets/MH2.jpg',
      address: 'VC Garden,Nehrunagar East, Coimbatore - 641048.',
      desc:
          "Description is the mode for transmitting a mental image of the particulars of a story. Together with dialogue, narration, exposition, and summarization, it is one of the most widely recognized of the fiction-writing modes",
    ),
    Item(
      title: 'Abirami Mahal',
      subtitle: 'Recommended',
      rating: 3.9,
      price: '\$15',
      rightCornerImageUrl: 'assets/MH3.jpg',
      address: 'VC Garden, 803/3B,Coimbatore - 641048, Tamil Nadu, India',
      desc:
          "Description is the mode for transmitting a mental image of the particulars of a story. Together with dialogue, narration, exposition, and summarization, it is one of the most widely recognized of the fiction-writing modes",
    ),
    Item(
      title: 'Bellezza Wedding Venue',
      subtitle: 'Trending',
      rating: 4.2,
      price: '\$25',
      rightCornerImageUrl: 'assets/MH4.jpg',
      address: 'VC Garden, 803/3B,  Kalapatti p.o.,Coimbatore - 641048, ',
      desc:
          "Description is the mode for transmitting a mental image of the particulars of a story. Together with dialogue, narration, exposition, and summarization, it is one of the most widely recognized of the fiction-writing modes",
    ),
    Item(
      title: 'BMN Kalyana Mandapam',
      subtitle: 'Popular',
      rating: 4.2,
      price: '\$25',
      rightCornerImageUrl: 'assets/MH4.jpg',
      address:
          'VC Garden, 803/3B, Veeriyampalayam Road, Nehrunagar East,Coimbatore - 641048, Tamil Nadu, India',
      desc:
          "Description is the mode for transmitting a mental image of the particulars of a story. Together with dialogue, narration, exposition, and summarization, it is one of the most widely recognized of the fiction-writing modes",
    ),
    // Add more items as needed
  ];
  //Search bar
  bool isPressed = false;

  List<Item> get filteredItems {
    if (selectedCategory == 'All') return allItems;
    return allItems.where((item) => item.subtitle == selectedCategory).toList();
  }

  bool isGridView = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: size.height * 0.05),
          SearchBar(size),
          _Malltopic(),
          SizedBox(height: size.height * 0.005),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.height * 0.02),
            child: Row(
              children: [
                Text(
                  'Marriage Hall',
                  style: AppTextStyles.poppins(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.list,
                        color: !isGridView ? Colors.green : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isGridView = false;
                        });
                      },
                    ),
                    SizedBox(width: size.width * 0.02),
                    IconButton(
                      icon: Icon(
                        Icons.grid_view,
                        color: isGridView ? Colors.blueAccent : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isGridView = true;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: isGridView
                ? GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      //crossAxisSpacing: size.width * 0.01,
                      //mainAxisSpacing: size.height * 0.01,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return buildGridItem(item, size);
                    },
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(size.height * 0.015),
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return _Mallcards(
                        item,
                      ); // same card widget for consistency
                    },
                  ),
          ),
        ],
      ),
    );
  }

  //Search Bar
  SearchBar(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.02,
        horizontal: size.width * 0.04,
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isPressed ? Colors.green : Colors.black,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isPressed ? Colors.green : Colors.black,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                isPressed = !isPressed;
              });
            },
            child: Icon(
              Icons.filter_list_outlined,
              color: isPressed ? Colors.green : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  // Topics in ALL,RECOMANDED,POPULAR,TRENDING.....
  _Malltopic() {
    Size size = MediaQuery.of(context).size;
    return Container(
      height: size.height * 0.04,
      margin: EdgeInsets.symmetric(vertical: size.height * 0.01),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.symmetric(horizontal: size.height * 0.02),
              padding: EdgeInsets.symmetric(
                horizontal: size.height * 0.02,
                vertical: size.width * 0.02,
              ),
              decoration: BoxDecoration(
                color: isSelected ? Colors.green : Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                category,
                style: AppTextStyles.poppins(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w200,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _Mallcards(Item item) {
    Size size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ItemDetailScreen(item: item)),
        );
      },
      child: Card(
        color: Colors.white,
        margin: EdgeInsets.symmetric(
          horizontal: size.height * 0.005,
          vertical: size.width * 0.01,
        ),
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.all(size.height * 0.01),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left image with fixed width
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.rightCornerImageUrl,
                  width: size.width * 0.3,
                  height: size.height * 0.15,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(width: size.width * 0.04),

              // Center content: title, subtitle, rating — Expanded fills available space
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      style: AppTextStyles.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text(
                      item.subtitle,
                      style: AppTextStyles.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: size.height * 0.01),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: size.width * 0.01),
                        Text(
                          item.rating.toString(),
                          style: AppTextStyles.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Right price and icon column with fixed width for consistency
              SizedBox(
                width: size.width * 0.15,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item.price,
                      style: AppTextStyles.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.favorite_border,
                        color: Colors.lightGreen,
                      ),
                      onPressed: () {
                        // Implement save/favorite functionality here
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  buildGridItem(Item item, Size size) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ItemDetailScreen(item: item)),
        );
      },
      child: Card(
        color: Colors.white,
        margin: EdgeInsets.symmetric(
          horizontal: size.height * 0.015,
          vertical: size.width * 0.01,
        ),
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.all(size.height * 0.015),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    item.rightCornerImageUrl,
                    width: double.infinity,
                    height: size.height * 0.15,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: size.height * 0.01),
                Text(
                  item.title,
                  style: AppTextStyles.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
                //SizedBox(height: size.height * 0.01),
                Text(
                  item.subtitle,
                  style: AppTextStyles.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
                //SizedBox(height: size.height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    SizedBox(width: size.width * 0.01),
                    Text(
                      item.rating.toString(),
                      style: AppTextStyles.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Text(
                      item.price,
                      style: AppTextStyles.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Spacer(),
                    IconButton(
                      icon: const Icon(
                        Icons.favorite_border,
                        color: Colors.lightGreen,
                      ),
                      onPressed: () {
                        // Save/favorite action here
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
