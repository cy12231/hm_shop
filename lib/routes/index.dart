//管理路由
import 'package:material_ui/material_ui.dart';
import 'package:hm_shop/pages/Main/index.dart';
import 'package:hm_shop/pages/Login/index.dart';

//根据app根级组件
Widget getRouteWidget() {
  return MaterialApp(
    //命名路由
    initialRoute: "/",
    routes: getRootRoutes(),
  );
}

//返回该 app 的路由配置
Map<String, Widget Function(BuildContext context)> getRootRoutes() {
  return {
    "/": (context) => MainPage(), // 主页路由
    "/login": (context) => LoginPage(), // 登录页路由
  };
}
