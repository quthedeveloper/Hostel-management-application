import 'package:flutter/material.dart';
import '../widgets/textFormField.dart';
import '../helpers/colors.dart';
import '../widgets/hostel_image.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/hostel_card.dart';
import '../helpers/hostel_data.dart';
import 'hostel_details.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
      body: SafeArea(
        child: SingleChildScrollView(

          padding: EdgeInsets.all(20),

           child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text('Hello Gabby',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold),
              ),
             

              Text('Good to see you.'),

              const SizedBox(height: 20,),

              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/hostel_list'),
                child: AbsorbPointer(
                  child: AppTextField(hint:'search for hostels',
                  prefixIcon: Icons.search,
                  ),
                ),
              ),

              const SizedBox(height: 30,),

              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Primary,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [
                    Expanded(
                      child:Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Find Your Perfect Hostel',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold
                          )),

                          const SizedBox(height: 6,),

                          Text('Discover great places near you',
                          style:TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.normal
                          )),
                        ],
                      ), ),
                    const SizedBox(width: 12,),

                    //const HostelImage(width: 88, height: 88)
                    // Image.asset('assets/images/af94dc9f1348574d0539f1169a825953.jpg')
                    ClipRRect(borderRadius: BorderRadius.circular(10),
                    child: Image.asset('assets/images/af94dc9f1348574d0539f1169a825953.jpg', width: 83,height: 83,))
                    
                    
                  ],
                )
              ),

              const SizedBox(height: 10,),

              Row(
                children: [
                  Text('Featured hostels',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/hostel_list'),
                    child: Text('View all',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Colors.blue,
                    ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10,),

              // Featured hostels: tap a card -> Hostel Details page
              for (final hostel in sampleHostels) ...[
                HostelCard(
                  hostel: hostel,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HostelDetailsPage(hostel: hostel),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
           ),
        ), 
        ),




    );
  }
}