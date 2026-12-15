import 'package:X/core/theme/app_colors.dart';
import 'package:X/core/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


void showPostOptionsMenu(BuildContext context, String username){
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.background,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context){
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: 8),

          child: Column(
            mainAxisSize: .min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              _menuItem(context, Icons.sentiment_dissatisfied_outlined, 'Not interested in this post'),
              Divider(color: AppColors.border, thickness: 0.6,),
              _menuItem(context, CupertinoIcons.person_badge_minus, 'Unfollow $username'),
              _menuItem(context, Icons.playlist_add, 'Add/remove from list'),
               _menuItem(context, CupertinoIcons. speaker_slash, 'Mute $username',),
              _menuItem(context, CupertinoIcons.nosign, 'Block $username',),
              _menuItem(context, CupertinoIcons.flag, 'Report post',),
              _menuItem(context, Icons.campaign_outlined, 'Request Community Note',),
              _menuItem(context, Icons.bar_chart_rounded, 'View Post Interactions',),
              _menuItem(context, Icons.speaker_notes_off_outlined, 'View Hidden Replies',),
            ],
          ),
        )
      );
    },
    );
}

Widget _menuItem(BuildContext context, IconData icon, String title){
  return ListTile(
    dense: true,
    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 2),
    leading: Icon(icon, color: AppColors.textPrimary, size: 22,),
    title: Text(title, style: AppTypography.caption.copyWith(color: AppColors.textPrimary),),
    onTap: (){},
  );
}