
//Ahmed Mohsen Baaghil

//Facebookgit




import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyFacebookClone());
}

/// التطبيق الرئيسي
class MyFacebookClone extends StatelessWidget {
  const MyFacebookClone({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // نخفي شعار debug
      home: FacebookHomePage(),
    );
  }
}

/// صفحة الهوم (الرئيسية)
class FacebookHomePage extends StatelessWidget {
  const FacebookHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// شريط العنوان (AppBar)
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, // نخفي الظل
        title: const Text(
          "    facebook",
          style: TextStyle(
            color: Colors.blue,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          // أيقونة إضافة
          IconButton(
            icon: const Icon(Icons.add_box_outlined, color: Colors.black),
            onPressed: () {},
          ),
          // أيقونة البحث
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          // أيقونة الرسائل + شارة الإشعار
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.message_outlined, color: Colors.black),
                onPressed: () {},
              ),
              // الشارة (Badge)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    "9+",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      /// محتوى الصفحة
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 شريط الأيقونات السفلي (Home - Groups - Reels - Marketplace - Notifications - Profile)
            Container(
              height: 55,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home, color: Colors.blue, size: 30),
                  Icon(Icons.group_outlined, color: Colors.black, size: 28),
                  FaIcon(FontAwesomeIcons.clapperboard,
                      color: Colors.black, size: 26), // Reels
                  FaIcon(FontAwesomeIcons.store,
                      color: Colors.black, size: 26), // Marketplace
                  Icon(Icons.notifications_none,
                      color: Colors.black, size: 28),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.blue,
                    child: Text(
                      "A",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 خانة "بم تفكر؟"
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.blue,
                    radius: 22,
                    child: Text(
                      "A",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Text(
                        "بم تفكر؟",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 القصص (Stories)
            Container(
              height: 170,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  storyCard(
                      "https://picsum.photos/200/300?random=1", "إنشاء قصة"),
                  storyCard(
                      "https://picsum.photos/200/300?random=2", "Amjed"),
                  storyCard(
                      "https://picsum.photos/200/300?random=3", "Sultan"),
                  storyCard(
                      "https://picsum.photos/200/300?random=4", "Ahmed"),
                ],
              ),
            ),

            const Divider(),

            // 🔹 منشور تجريبي
            postCard(
              profilePic: "A", // حرف بدل صورة بروفايل
              name: "Abdulrhman Mohamed",
              time: "5 أغسطس",
              text: "إبحث عن عمل بكالريوس محاسبة...",
              postImage: "https://picsum.photos/500/300?random=5",
            ),
          ],
        ),
      ),
    );
  }

  /// 🔸 كارت للقصص
  Widget storyCard(String imgUrl, String name) {
    return Container(
      width: 110,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: NetworkImage(imgUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            padding: const EdgeInsets.all(5),
            width: double.infinity,
            child: Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔸 كارت للمنشورات
  Widget postCard({
    required String profilePic,
    required String name,
    required String time,
    required String text,
    required String postImage,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// معلومات البوست (بروفايل + اسم + وقت)
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  profilePic, // هنا أول حرف من الاسم
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(time,
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz),
            ],
          ),

          const SizedBox(height: 10),
          Text(text),
          const SizedBox(height: 10),

          /// صورة المنشور
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(postImage),
          ),

          const SizedBox(height: 10),

          /// أيقونات التفاعل (إعجاب - تعليق - مشاركة)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              iconText(Icons.thumb_up_alt_outlined, "إعجاب"),
              iconText(Icons.mode_comment_outlined, "تعليق"),
              iconText(Icons.share_outlined, "مشاركة"),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔸 أيقونة + نص (للتفاعل)
  Widget iconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[700]),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(color: Colors.grey[700])),
      ],
    );
  }
}
