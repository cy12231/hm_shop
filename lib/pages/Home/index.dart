import 'package:hm_shop/components/Home/HmCategory.dart';
import 'package:hm_shop/components/Home/HmHot.dart';
import 'package:hm_shop/components/Home/HmMoreList.dart';
import 'package:hm_shop/components/Home/HmSuggestion.dart';
import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hm_shop/components/Home/HmSlider.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<BannerItem> _bannerList = [
    BannerItem(
      id: '1',
      imgUrl: 'https://plus.unsplash.com/premium_photo-1797351273953-fe85a488b627?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    ),
    BannerItem(
      id: '2',
      imgUrl: 'https://images.unsplash.com/photo-1794852666814-e63d510a3f30?q=80&w=386&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    ),
    BannerItem(
      id: '3',
      imgUrl: 'https://images.unsplash.com/photo-1789758691257-6979b2ca8919?q=80&w=388&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDE%3D',
    ),
  ];

  // 获取滚动容器的内容
  List<Widget> _getScrollChildren() {
    return [
      //包裹普通 Widget 的 sliver 家族的组件
      SliverToBoxAdapter(
        child: HmSlider(bannerList: _bannerList), //轮播图组件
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
