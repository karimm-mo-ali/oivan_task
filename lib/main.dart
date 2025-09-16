import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/dependency_injection.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
/**/ 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  setupGetIt();

  runApp(OivanTask(appRouter: AppRouter()));
}

class OivanTask extends StatelessWidget {
  final AppRouter appRouter;
  const OivanTask({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Oivan Task',
        initialRoute: Routes.usersScreen,
        onGenerateRoute: appRouter.generateRoute,
      ),
    );
  }
}
