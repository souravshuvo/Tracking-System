import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class PullRefresh extends StatefulWidget {
  final Widget child;
  final Function(RefreshController refreshController) onRefresh;
  final Function(RefreshController refreshController) onLoading;
  const PullRefresh(
      {Key key, @required this.child, this.onRefresh, this.onLoading})
      : super(key: key);

  @override
  State<PullRefresh> createState() => _PullRefreshState();
}

class _PullRefreshState extends State<PullRefresh> {
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() {
    widget.onRefresh(refreshController);
    //if (!UserData.isLoading) refreshController.loadComplete();
  }

  void _onLoading() {
    widget.onLoading(refreshController);
    //if (!UserData.isLoading) refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
        enablePullDown: true,
        controller: refreshController,
        onLoading: _onLoading,
        onRefresh: _onRefresh,
        header: ClassicHeader(),
        child: widget.child);
  }
}
