import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

    body:Container(
      width: double.infinity,
      height: double.infinity,
      decoration:BoxDecoration(
        // gradient shows if the photo asset is missing, so the
        // screen never breaks while assets are being set up
        // gradient: const LinearGradient(
        //   begin: Alignment.topCenter,
        //   end: Alignment.bottomCenter,
        //   colors: [Color(0xFF1E3A5F), Color(0xFF0F172A)],
        // ),
        
        image: DecorationImage(image:AssetImage('assets/images/af94dc9f1348574d0539f1169a825953.jpg'),
        fit:BoxFit.cover,),
        
         
      ),
    child: Container(
    
      color: Colors.black.withValues(alpha: 0.5),
      child: SafeArea(
        child:Column(
          children: [

            // SizedBox(height: 60,),

           const Spacer(flex: 3,),

            // SizedBox(height: 60,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                  const Icon(Icons.home_work, size: 64, color: Color(0xFFF59E0B)),

                  SizedBox(width: 25,),

                   Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Column(
                      children: [
                        Text('RESIDENCE',
                       style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: Colors.white
                       ), ),

                        // SizedBox(height: 5,),

                        Text('Hostel Management System',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          // letterSpacing: 1.5,
                          color: Colors.white,
                        ),)
                      ],
                     ),
                   ),
              ],
            ),

            const Spacer(flex: 3,),

            SizedBox(height: 50,),

           const Text('YOUR NEXT \n HOME AWAITS',
           textAlign: TextAlign.center,
           style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.5,
           ),),

           const SizedBox(height:15,),

           const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Safe, Confortable & And Affodable Hostel For Students',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18,
            color: Colors.white),),
            ),

            const Spacer(flex: 2,),

            Padding(
              padding:  const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(onPressed:() {
                  Navigator.pushNamed(context, '/role-selection');
                },style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45)),
                ),
                 child: Text('Get Started',
                 style: TextStyle(
                  fontSize: 17
                 ),)),
              ),),

              SizedBox(height: 25,),

              Padding(padding: EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(onPressed:() {
                  Navigator.pushNamed(context, '/login_page');
                }, style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(45)),
                ),
                
                child: Text('Login',
                style: TextStyle(
                      fontSize: 17,
                      color: Colors.white
                ),)),
              ),),

          SizedBox(height: 50,),

          Spacer(),

          ],
        ) ),
    ),     
    ),
    );
  }
}