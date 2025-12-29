import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:parity_cube_project/common_Utils/common_widget.dart';
import 'package:parity_cube_project/features/presentation/pages/dashbaord_page/featured_data_widget.dart';
import 'package:parity_cube_project/features/presentation/pages/dashbaord_page/popular_data_widget.dart';
import 'package:parity_cube_project/features/presentation/pages/dashbaord_page/top_data_widget.dart';

class DashboardPageMain extends StatefulWidget {
  const DashboardPageMain({super.key});

  @override
  State<DashboardPageMain> createState() => _AnimatedTabsPageState();
}

class _AnimatedTabsPageState extends State<DashboardPageMain>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 238, 241),
      floatingActionButton: ClipOval(
        child: Image.asset(
          'assets/images/dollar_float.png',
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 7),
          buildTabBar(),
          const SizedBox(height: 7),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const BouncingScrollPhysics(),
              children: [
                TopDataWidget(),
                PopularDataWidget(),
                FeaturedDataWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TabBar(
        onTap: (value) {
          if (kDebugMode) {}
          // if (value == 0) {
          //   final bloc = context.read<TopDealBloc>();
          //   final state = bloc.state;
          //   bloc.add(LoadTopDeals(state.page!, state.perPage!));
          //   print("the tab value is $value");
          // } else if (value == 1) {
          //   final bloc = context.read<PopularDealBloc>();
          //   final state = bloc.state;
          //   bloc.add(LoadPopularDeals(state.page ?? 1, state.perPage ?? 10));
          // } else {
          //   final bloc = context.read<FeaturedDealBloc>();
          //   final state = bloc.state;
          //   bloc.add(LoadFeaturedDeals(state.page ?? 1, state.perPage ?? 10));
          // }
        },
        controller: _tabController,
        dividerColor: Colors.transparent,

        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.blue,
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.black87,
        labelStyle: CommonWidget.appTextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        splashBorderRadius: BorderRadius.circular(12),
        tabs: [
          SizedBox(width: 100, child: Tab(text: "TOP")),
          SizedBox(width: 100, child: Tab(text: "POPULAR")),
          SizedBox(width: 100, child: Tab(text: "FEATURED")),
        ],
      ),
    );
  }
}
