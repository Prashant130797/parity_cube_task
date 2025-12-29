import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/common_Utils/common_app_bar.dart';
import 'package:parity_cube_project/common_Utils/common_widget.dart';
import 'package:parity_cube_project/features/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/navigation/navigation_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/navigation/navigation_state.dart';
import 'package:parity_cube_project/features/presentation/pages/dashbaord_page/dashbaord_page.dart';
import 'package:parity_cube_project/features/presentation/pages/desidime_page.dart/desidime_page_webview.dart';

class CommonDashboard extends StatelessWidget {
  const CommonDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return Scaffold(
          appBar: CommonAppBar(title: title(state.currentIndex)),
          body: IndexedStack(
            index: state.currentIndex,
            children: const [DashboardPageMain(), DesiDimePage()],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'assets/images/paritycube_logo.jpeg',
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Parity Cube",
                        style: CommonWidget.appTextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "parityCube@gmail.com",
                        style: CommonWidget.appTextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                drawerItem(
                  context,
                  state.currentIndex,
                  0,
                  Icons.home,
                  "Deals",
                  'assets/images/hot-deal.png',
                  'assets/images/hot-deal-blue.png',
                ),
                drawerItem(
                  context,
                  state.currentIndex,
                  1,
                  Icons.local_offer,
                  "DesiDime",
                  'assets/images/internet.png',
                  'assets/images/internet-blue.png',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //

  Widget drawerItem(
    BuildContext context,
    int selectedIndex,
    int index,
    IconData icon,
    String title,
    String assestImgNormal,
    String assestImgBlue,
  ) {
    return ListTile(
      leading: ClipOval(
        child: Image.asset(
          selectedIndex == index ? assestImgBlue : assestImgNormal,
          width: 30,
          height: 30,
          fit: BoxFit.cover,
          // color: selectedIndex == index ? Colors.blue : null,
        ),
      ),
      title: Text(
        title,
        style: CommonWidget.appTextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
      ),
      selected: selectedIndex == index,
      onTap: () {
        Navigator.pop(context);
        context.read<NavigationBloc>().add(ChangeTab(index));
      },
    );
  }

  String title(int index) {
    switch (index) {
      case 1:
        return "DesiDime";
      case 2:
        return "Settings";
      default:
        return "Deals";
    }
  }
}
