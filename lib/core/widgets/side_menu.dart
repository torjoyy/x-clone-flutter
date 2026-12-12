import 'package:material_ui/material_ui.dart';
import 'package:x/core/theme/app_colors.dart';
import 'package:x/core/theme/app_radius.dart';
import 'package:x/core/theme/app_spacing.dart';
import 'package:x/core/theme/app_typography.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      //drawer color
      backgroundColor: AppColors.background,
      width: 300,

      child: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            
            //Profile header
            DrawerHeader(
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border(
                  bottom: BorderSide(
                    color: Colors.transparent,
                    width: 0
                  )
                )
              ),
              
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  CircleAvatar(
                    radius: AppRadius.lg,
                    backgroundColor: AppColors.background,
                    backgroundImage: AssetImage('assets/profile.png'),
                  ),
                  SizedBox(height: AppSpacing.sm,),
                  Text('Torjoy', style: AppTypography.title,),
                  SizedBox(height: AppSpacing.sm,),
                  Text('@torjoy', style: AppTypography.caption,),
                  SizedBox(height: AppSpacing.sm,),
                  Row(
                    children: [
                      Text('450', style: AppTypography.body,),
                      SizedBox(width: AppSpacing.sm,),
                      Text('Follower', style: AppTypography.caption,),
                      SizedBox(width: AppSpacing.md,),
                      Text('680', style: AppTypography.body,),
                      SizedBox(width: AppSpacing.sm,),
                      Text('Following', style: AppTypography.caption,),
                    ],
                  )

                ],
              )
            ),

            //Menu Items
            Expanded(
              child: Column(
                children: [
                  //profile
                  ListTile(
                    leading: Icon(Icons.person_outline, color: AppColors.textPrimary,),
                    title: Text('Profile', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Preium
                  ListTile(
                    leading: Icon(Icons.verified_outlined, color: AppColors.textPrimary,),
                    title: Text('Premium', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Calls
                  ListTile(
                    leading: Icon(Icons.call_outlined, color: AppColors.textPrimary,),
                    title: Text('Calls', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Communities
                  ListTile(
                    leading: Icon(Icons.people_outline, color: AppColors.textPrimary,),
                    title: Text('Communities', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //History
                  ListTile(
                    leading: Icon(Icons.bookmark_border, color: AppColors.textPrimary,),
                    title: Text('History', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Lists
                  ListTile(
                    leading: Icon(Icons.list_alt, color: AppColors.textPrimary,),
                    title: Text('Lists', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Spaces
                  ListTile(
                    leading: Icon(Icons.mic_none, color: AppColors.textPrimary,),
                    title: Text('Spaces', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  //Creator Studio
                  ListTile(
                    leading: Icon(Icons.rocket_launch_outlined, color: AppColors.textPrimary,),
                    title: Text('Creator Studio', style: AppTypography.body,),
                    dense: true,
                    onTap: (){},
                  ),
                  
                  Spacer(),
                  //Automate Work
                  ListTile(
                    leading: Icon(Icons.auto_awesome_outlined, color: AppColors.textPrimary, size: 18,),
                    title: Text('Automate Work', style: AppTypography.caption,),
                    dense: true,
                    onTap: (){},

                    
                    trailing: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Text('New', style: TextStyle(color: AppColors.textPrimary),),
                    ),
                  ),
                  
                  //Settings
                  ListTile(
                    leading: Icon(Icons.settings_outlined, color: AppColors.textPrimary, size: 18,),
                    title: Text('Settings and privacy', style: AppTypography.caption,),
                    dense: true,
                    onTap: (){},
                  ),
                  //profile
                  ListTile(
                    leading: Icon(Icons.logout, color: AppColors.textPrimary, size: 18,),
                    dense: true,
                    onTap: (){},
                  ),
                ],  
              )
            )

          ],
        )
      ),
    );
  }
}