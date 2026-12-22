import 'package:carousel_slider/carousel_slider.dart';
import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';

class HmSlider extends StatefulWidget {
  final List<BannerItem> bannerList;
  HmSlider({Key? key, required this.bannerList}) : super(key: key);

  @override
  _HmSliderState createState() => _HmSliderState();
}

class _HmSliderState extends State<HmSlider> {
  Widget _getSlider() {
    //在 flutter 中获取屏幕宽度的方法
    final double screenWidth = MediaQuery.of(context).size.width;
    // 返回轮播图插件
    //根据数据渲染不同的轮播图插件
    return CarouselSlider(
      items: List.generate(widget.bannerList.length, (int index) {
        return Image.network(
          widget.bannerList[index].imgUrl,
          fit: BoxFit.cover,
          width: screenWidth,
        );
      }),

      options: CarouselOptions(
        autoPlayInterval: Duration(seconds: 5),
        height: 200,
        viewportFraction: 1,
        autoPlay: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //stack -> 轮播图 搜索框 指示灯导航
    return Stack(children: [_getSlider()]);
    // return Container(
    //   height: 200,
    //   color: Colors.red,
    //   alignment: Alignment.center,
    //   child: Text("轮播图", style: TextStyle(color: Colors.white, fontSize: 20)),
    // );
  }
}
