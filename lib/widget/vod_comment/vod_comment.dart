import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/vod_comment/vod_comment.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/vod_state/vod_event.dart';
import 'package:b2c_app_htv_phone_flutter/widget/comment/comment_view.dart';
import 'package:b2c_app_htv_phone_flutter/widget/comment/htv_comment_dialog.dart';
import 'package:b2c_app_htv_phone_flutter/widget/vod_comment/avatar_comment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../repositorys/style/app_color.dart';
import '../../repositorys/style/app_theme.dart';
import '../../state_management/vod_state/vod_bloc.dart';
import '../../state_management/vod_state/vod_state.dart';

class VodComment extends StatefulWidget {
  const VodComment({super.key});

  @override
  State<VodComment> createState() => _VodComment();
}

class _VodComment extends State<VodComment> {

  void _showBottomSheetAction(BuildContext context, VodCommentItem item, int index) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.black87,
        builder: (BuildContext modelContext) {
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
            child: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColor.surface,
                    ),
                    child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          AppController.showBottomSheet(
                              context,
                              HtvCommentDialog(
                                  text: item.comment, onSubmit: (value) {
                                    context.read<VodBloc>().add(EditCommentVod(item.id, value, index));
                              }));
                        },
                        child: Text(localizations.edit,
                            style: TextStyle(color: Colors.white)))),
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColor.surface,
                    ),
                    child: TextButton(
                        onPressed: () {
                          AppController.showDialogConfirm(context,
                              msg: localizations.confirm_delete_comment,
                              onConfirm: () {
                            Navigator.of(context).pop();
                            context
                                .read<VodBloc>()
                                .add(DeleteCommentVod(item.id, index));
                            Navigator.of(context).pop();
                          });
                        },
                        child: Text(localizations.delete,
                            style: TextStyle(color: Colors.white)))),
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColor.surface,
                    ),
                    child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(localizations.cancel,
                            style: TextStyle(color: Colors.white)))),
              ],
            ),
          );
        });
  }

  void _showBottomSheetComment(
      BuildContext context, List<VodCommentItem> commentList) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext modelContext) {
        return Container(
          width: double.infinity,
          constraints: BoxConstraints(
              minHeight: (1 - AppTheme.ratioHeightPlayerDefault).sh - 80.h),
          color: AppColor.colorBackgroundCommon,
          child: Column(
            spacing: 10,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(spacing: 10, children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(localizations.comment_title,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold)),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Icon(Icons.close, color: Colors.white, size: 25),
                      ),
                    ],
                  ),
                  BlocSelector<VodBloc, VodState, List<VodCommentItem>?>(
                    selector: (VodState state) => state.commentList,
                    builder: (BuildContext context,
                        List<VodCommentItem>? commentList) {
                      return Visibility(
                        visible: commentList != null && commentList.isNotEmpty,
                        replacement: Expanded(
                          child: Center(
                            child: Text(localizations.validate_comment_empty,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16.sp)),
                          ),
                        ),
                        child: ListView.builder(
                            physics: BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: commentList?.length ?? 0,
                            itemBuilder: (BuildContext context, int index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: AppColor.colorGreyThird
                                          .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(
                                          AppTheme.radiusDefault),
                                      border: Border.all(
                                        color: AppColor.secondary,
                                        width: 1,
                                      ),
                                    ),
                                    padding: EdgeInsets.only(
                                        top: 5, bottom: 10, left: 15),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              children: [
                                                Row(
                                                  spacing: 5,
                                                  children: [
                                                    AvatarComment(),
                                                    Text(
                                                        commentList?[index]
                                                                .username ??
                                                            "",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 15.sp))
                                                  ],
                                                )
                                              ],
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  VodCommentItem? comment =
                                                      commentList?[index];
                                                  if (comment != null) {
                                                    _showBottomSheetAction(
                                                        context, comment, index);
                                                  }
                                                },
                                                icon: Icon(Icons.more_vert,
                                                    color: Colors.white))
                                          ],
                                        ),
                                        Text(
                                          commentList?[index].comment ?? "",
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15.sp),
                                        )
                                      ],
                                    )),
                              );
                            }),
                      );
                    },
                  )
                ]),
              )),
              CommentView(onSubmit: (value) {
                context.read<VodBloc>().add(AddCommentVod(value));
              })
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return BlocSelector<VodBloc, VodState, List<VodCommentItem>?>(
      selector: (state) => state.commentList,
      builder: (BuildContext context, state) {
        return InkWell(
          onTap: () {
            _showBottomSheetComment(context, state ?? []);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.colorGreyThird.withValues(alpha: 0.7),
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.all(Radius.circular(AppTheme.radiusDefault)),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 7,
                  children: [
                    Text(localizations.comment_vod((state?.length ?? 0)),
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.white,
                          letterSpacing: 0.5,
                          fontSize: 15,
                        )),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        AvatarComment(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 7, horizontal: 10),
                            decoration: BoxDecoration(
                              color: AppColor.secondary,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(50)),
                            ),
                            child: Text(localizations.add_comment,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 12.sp)),
                          ),
                        )
                      ],
                    )
                  ],
                )),
          ),
        );
      },
    );
  }
}
