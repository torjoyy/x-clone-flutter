import 'package:material_ui/material_ui.dart';
import 'package:x/core/theme/app_colors.dart';
import 'package:x/core/widgets/side_menu.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {

    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(

      key: scaffoldKey,
      backgroundColor: AppColors.background,
      
      appBar: AppBar(
        
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: Image.asset('assets/logo.png', height: 32, width: 32,),

        leading: GestureDetector(
          onTap: (){
            scaffoldKey.currentState?.openDrawer();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/profile.png'),
            ),
          ),
        ),
      ),

      drawer: SideMenu(),

      body: Center(child: Text('Welcome to x')),
    );
  }
}