import 'package:material_ui/material_ui.dart';
import 'package:hm_shop/pages/Home/index.dart';
import 'package:hm_shop/pages/Category/index.dart';
import 'package:hm_shop/pages/Cart/index.dart';
import 'package:hm_shop/pages/Mine/index.dart';

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //定义数据，根据数据渲染 4 个导航
  //应用程序导航固定
  //每个导航项包含图标和文本
  final List<Map<String, Object>> _tabList = [
    {"icon": Icons.home, "text": "首页"},
    {"icon": Icons.category, "text": "分类"},
    {"icon": Icons.shopping_cart, "text": "购物车"},
    {"icon": Icons.person, "text": "我的"},
  ];

  int _currentIndex = 0;

  List<BottomNavigationBarItem> _getTabBarWidget() {
    return List.generate(_tabList.length, (int index) {
      return BottomNavigationBarItem(
        icon: Icon(_tabList[index]["icon"] as IconData),
        label: _tabList[index]["text"] as String,
      );
    });
  }

  List<Widget> _getTabWidget() {
    return [HomeView(), CategoryView(), CartView(), MineView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // safeArea 避开安全区组件
      body: SafeArea(
        child: IndexedStack(index: _currentIndex, children: _getChildren()),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromARGB(255, 164, 10, 10),
        unselectedItemColor: const Color.fromARGB(255, 8, 9, 8),

        onTap: (int index) {
          //index 及当前点击的索引
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed, // 4 个导航项固定显示图标和文字
        currentIndex: _currentIndex,
        items: _getTabBarWidget(),
      ),
    );
  }

  List<Widget> _getChildren() {
    return _getTabWidget();
  }
}
