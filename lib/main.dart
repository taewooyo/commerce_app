import 'package:flutter/material.dart';

import 'core/theme/theme_data.dart';
import 'data/data_source/remote/display.api.dart';
import 'domain/usecase/display/display.usecase.dart';
import 'domain/usecase/display/menu/get_menus.usecase.dart';
import 'presentation/main/cubit/mall_type_cubit.dart';
import 'presentation/routes/routes.dart';
import 'service_locator.dart';

void main() async {
  setLocator();
  // final menus = await DisplayUseCase(
  //   DisplayRepositoryImpl(DisplayMockApi()),
  // ).excute(usecase: GetMenusUsecase(MallType.market));

  // final menus = await locator<DisplayUseCase>()
  //     .excute(usecase: GetMenusUsecase(MallType.market));
  // print(menus);

  final data = await locator<DisplayApi>().getViewModulesByTabId(10001);
  print(data);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      theme: CustomThemeData.themeData,
    );
  }
}
