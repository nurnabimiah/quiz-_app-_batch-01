

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Role Selection"),
        centerTitle:  true
        ,
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Text('Welcome!', style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),

            const Text('Please select your role to continue', style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
            SizedBox(height: 40,),
            
            ElevatedButton.icon(
                onPressed: (){
                  context.go('/student_login');
                  },
                label: Text('Student',style: TextStyle(fontSize: 18),),
                icon: Icon(Icons.school,size: 28,),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(200, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                  )
                )

            
            ),
            SizedBox(height: 20,),

            // admin
            ElevatedButton.icon(
                onPressed: (){
                  context.go('/admin_auth');
                },


                label: Text('Admin',style: TextStyle(fontSize: 18),),
                icon: Icon(Icons.admin_panel_settings,size: 28,),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 60),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                    )
                )


            ),


            
            


          ],


        ),
      ),



    );
  }
}
