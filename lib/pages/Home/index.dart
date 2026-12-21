import 'package:hm_shop/components/Home/HmCategory.dart';
import 'package:hm_shop/components/Home/HmHot.dart';
import 'package:hm_shop/components/Home/HmMoreList.dart';
import 'package:hm_shop/components/Home/HmSuggestion.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hm_shop/components/Home/HmSlider.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // 获取滚动容器的内容
  List<Widget> _getScrollChildren() {
    return [
      //包裹普通 Widget 的 sliver 家族的组件
      SliverToBoxAdapter(
        child: HmSlider(), //轮播图组件
      ),
      SliverToBoxAdapter(
        child: SizedBox(height: 10), //间距组件
      ),
      SliverToBoxAdapter(
        child: HmCategory(), //分类品组件
      ),
      SliverToBoxAdapter(
        child: SizedBox(height: 10), //间距组件
      ),
      SliverToBoxAdapter(
        child: HmSuggestion(), //推荐商品组件
      ),
      SliverToBoxAdapter(
        child: SizedBox(height: 10), //间距组件
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(child: HmHot()),
              SizedBox(width: 10),
              Expanded(child: HmHot()),
            ],
          ),
        ),
      ),
      SliverToBoxAdapter(
        child: SizedBox(height: 10), //间距组件
      ),
      HmMoreList(), //更多商品组件
    ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollChildren());
  }
}
