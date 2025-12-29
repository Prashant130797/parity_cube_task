import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/common_Utils/common_widget.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/data/model/top_model_main.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_state.dart';

class TopDataWidget extends StatefulWidget {
  const TopDataWidget({super.key});

  @override
  State<TopDataWidget> createState() => _TopDataWidgetState();
}

class _TopDataWidgetState extends State<TopDataWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  void scrollToBottomManually() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent - 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return getTopDataUI(context);
  }

  getTopDataUI(BuildContext context) {
    return CustomMaterialIndicator(
      backgroundColor: Colors.white,
      indicatorBuilder: (context, controller) {
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: CircularProgressIndicator(
            color: Colors.redAccent,
            value:
                controller.state.isLoading
                    ? null
                    : math.min(controller.value, 1.0),
          ),
        );
      },
      onRefresh: () async {
        context.read<TopDealBloc>().add(RefreshTopDeals());
      },
      child: BlocConsumer<TopDealBloc, TopDealState>(
        listener: (context, state) {
          if (state.topDealStatus == TopDealStatus.success) {
            if (state.page != 1) {
              scrollToBottomManually();
            }
          }
          if (state.topDealStatus == TopDealStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? ""),
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
            context.read<TopDealBloc>().add(RefreshTopDeals());
          }
        },
        builder: (_, state) {
          if (state.topDealStatus == TopDealStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.topDealStatus == TopDealStatus.error) {
            // return Center(child: Text(state.errorMessage ?? ""));
          }
          if (state.topDealStatus == TopDealStatus.success) {
            return NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 90) {
                  final bloc = context.read<TopDealBloc>();
                  final state = bloc.state;
                  if (NetworkChecker().isConnected) {
                    bloc.add(AddTopDeals(state.page! + 1, state.perPage! + 10));
                  }
                }
                return false;
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.topDealsData?.deals.length,
                itemBuilder: (context, index) {
                  final deal = state.topDealsData?.deals[index];
                  return TweenAnimationBuilder<double>(
                    duration: Duration(milliseconds: 300 + (index * 40)),
                    tween: Tween(begin: 0, end: 1),
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(0, 30 * (1 - value)),
                        child: Opacity(opacity: value, child: child),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),

                      margin: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(0.0),
                                child: Container(
                                  color: Colors.transparent,
                                  // width: 100,
                                  // height: 100,
                                  height:
                                      MediaQuery.of(context).size.height * 0.1,
                                  width:
                                      MediaQuery.of(context).size.width * 0.3,
                                  alignment: Alignment.center,
                                  child: CachedNetworkImage(
                                    fit: BoxFit.contain,
                                    imageUrl: deal?.imageMedium ?? "",
                                    placeholder:
                                        (context, url) => SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(),
                                        ),
                                    errorWidget:
                                        (context, url, error) =>
                                            Icon(Icons.error),
                                  ),
                                ),
                              ),
                              Expanded(child: Container(color: Colors.amber)),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/thumb_up.png",
                                      height: 14,
                                      width: 14,
                                      color: Colors.grey,
                                    ),
                                    // Icon(Icons.thumb_up_alt_outlined, size: 14),
                                    SizedBox(width: 1),
                                    Text(
                                      "100",
                                      style: CommonWidget.appTextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/comment.png",
                                      height: 14,
                                      width: 14,
                                      color: Colors.grey,
                                    ),
                                    // Icon(Icons.comment_outlined, size: 14),
                                    SizedBox(width: 1),
                                    Text(
                                      deal?.commentsCount.toString() ?? "-",
                                      style: CommonWidget.appTextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Row(
                                  children: [
                                    // Icon(Icons.punch_clock, size: 14),
                                    Image.asset(
                                      "assets/images/clock.png",
                                      height: 14,
                                      width: 14,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 1),
                                    Text(
                                      deal!.formattedCreatedAt,
                                      style: CommonWidget.appTextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Text(
                                "At ${deal.store?.name ?? "Other"}",
                                style: CommonWidget.appTextStyle(
                                  fontSize: 12,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
