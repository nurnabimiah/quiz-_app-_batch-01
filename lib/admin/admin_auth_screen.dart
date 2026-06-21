


import 'package:class_1/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AdminAuthScreen extends StatefulWidget {
  const AdminAuthScreen({super.key});

  @override
  State<AdminAuthScreen> createState() => _AdminAuthScreenState();
}

class _AdminAuthScreenState extends State<AdminAuthScreen> {

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    // TODO: implement dispose
    super.dispose();
  }




  void loginAdmin() async{
    if(_formKey.currentState!.validate()){
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      final authProvider = context.read<AuthProvider>();
      final success = await authProvider.loginAdmin(email, password);

      if(success && mounted){

        context.go('/admin_home');
      }



    }



  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Admin Login"),
        centerTitle:  true,
        leading: IconButton(
            onPressed: (){
              context.go('/');
            },
            icon: Icon(Icons.arrow_back)


        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Consumer<AuthProvider>(
              builder: (context,authProvider,child) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    SizedBox(height: 20,),

                    Icon(Icons.admin_panel_settings,size: 80, color: Colors.blue,),
                    SizedBox(height: 20,),
                    const Text('Admin Authentication', style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                    SizedBox(height: 20,),


                    if(authProvider.errMsg !=null)
                      Container(
                        padding: EdgeInsets.all(10),
                        color: Colors.red,
                        child: Text(authProvider.errMsg!,style: TextStyle(color: Colors.white),textAlign: TextAlign.center,),


                      ),
                    SizedBox(height: 20,),




                    //email
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email)

                      ),
                      validator: (value){
                        if(value ==null || value.isEmpty){
                          return 'Please enter your email';
                        }
                        return null;
                      },



                    ),
                    SizedBox(height: 20,),

                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                          labelText: "Password",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock)

                      ),
                      obscureText: true,
                      validator: (value){
                        if(value ==null || value.isEmpty){
                          return 'Please enter your password';
                        }
                        return null;
                      },

                    ),
                    SizedBox(height: 20,),

                    ElevatedButton(
                        onPressed: authProvider.isLoading?null: loginAdmin,
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50)
                        ),
                        child: authProvider.isLoading? CircularProgressIndicator(color: Colors.blue,):Text('Login',style: TextStyle(fontSize: 18),)
                    )



                  ],
                );
              }
            ),
          ),
        ),
      ),



    );
  }
}

