// // ignore_for_file: prefer_const_constructors

// import 'dart:developer';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:najd/Features/main_guide/screens/guide_profile_screen.dart';
// import 'package:najd/core/helpers/app_helper.dart';
// import 'package:najd/core/models/guide_model.dart';

// class DisplayGuideWidget extends StatelessWidget {
//   const DisplayGuideWidget({
//     super.key,
//     required this.guide,
//     this.trailingIcon,
//     this.onTap,
//     this.onTrainingTap,
//     this.suffixIcon,
//     this.displayBio = false,
//     this.onSeeProfileTap,
//     this.isPending = false,
//     this.showDetailsBtn = true,
//   });

//   final GuideModel guide;
//   final Widget? trailingIcon;
//   final void Function()? onTap;
//   final void Function()? onTrainingTap;
//   final Widget? suffixIcon;
//   final bool displayBio;
//   final void Function()? onSeeProfileTap;
//   final bool isPending;
//   final bool showDetailsBtn;

//   @override
//   Widget build(BuildContext context) {
//     final totalStartRates = guide.rates.fold<double>(0, (previousValue, element) => previousValue + element.rating);
//     final averageRate = guide.rates.isNotEmpty ? totalStartRates / guide.rates.length : 0.0;
//     // log(':::::::::::: Total Rates: $averageRate');
    
//     return Container(
//       // Replaced Card with a Container to remove elevation/border
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
//       decoration: BoxDecoration(
//         color: Colors.white, // Adjust the background color as needed
//         borderRadius: BorderRadius.circular(10.0),
//         boxShadow: [
//           BoxShadow(
//             // Slight shadow to create a subtle effect without the Card's default elevation
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: const Offset(0, 3), // changes position of shadow
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           ListTile(
//             contentPadding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10),
//             // dense: true,
//             isThreeLine: true,
//             leading: ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Container(
//                 width: 70,
//                 height: double.maxFinite,
//                 decoration: const BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage('assets/images/default_avatar.png'),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 child: guide.image != null? CachedNetworkImage(
//                   imageUrl: guide.image ?? '',
//                   fit: BoxFit.cover,
//                   placeholder: (context, url) {
//                     return LinearProgressIndicator(
//                       // color: Colors.grey.shade200,
//                       color: Theme.of(context).primaryColorLight.withOpacity(0.15),
//                       backgroundColor: Colors.grey.shade100,
//                     );
//                   },
//                   errorWidget: (context, url, error) => Image.asset(
//                     'assets/images/default_avatar.png',
//                     fit: BoxFit.cover,
//                   ),
//                 ) : null,
//               ),
//             ),
//             title: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   '${guide.firstName} ${guide.lastName}',
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
          
//                 if (trailingIcon != null)
//                   IconButton(
//                     padding: EdgeInsets.zero,
//                     icon: trailingIcon!,
//                     onPressed: onTrainingTap,
//                   ),
//               ],
//             ),
//             subtitle: Column(
//               // Aligns items to the left
//               crossAxisAlignment: CrossAxisAlignment.start, 
//               children: [
//                 if (displayBio) ... [
//                   Text(guide.shortBio,
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 1,  
//                   ),
//                   const SizedBox(height: 5),
//                 ],
          
//                 // -- guide rates
//                 AppHelper.getRateStars(starSize: 16, initialRating: averageRate),
//                 const SizedBox(height: 10),
          
//                 if (!showDetailsBtn)
//                   SizedBox(
//                     height: 25,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         OutlinedButton(
//                           onPressed: onSeeProfileTap,
//                           child: Text('Profile'),
//                         ),
            
//                         if (suffixIcon != null) suffixIcon!,
//                       ],
//                     ),
//                   ),
//                 if (showDetailsBtn && suffixIcon != null) Align(alignment: AlignmentDirectional.centerEnd, child: suffixIcon!),
//               ],
//             ),
//             // trailing: Column(
//             //   children: [
                
//             //   ],
//             // ),
//             onTap: onTap,
//           ),

//           if (showDetailsBtn)
//           Container(
//             height: 35,
//             padding: EdgeInsets.only(bottom: 10),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 OutlinedButton(
//                   onPressed: onSeeProfileTap,
//                   child: Text('Profile'),
//                 ),
//                 OutlinedButton(
//                   onPressed: onTap,
//                   child: Text('Request Details'),
//                 ),
            
//                 // if (suffixIcon != null) Flexible(child: suffixIcon!),
//               ],
//             ),
//           ),

//           // ويدجت لعرض ضرورة الدفع لاكتمال الطلب
//           // _buildPaymentWidget(),
//           // _buildPaymentWidget2(),
//           // _buildPaymentWidget3(),
//           // _buildPaymentWidget4(),
//           // _buildPaymentWidget5(),
//           // _buildPaymentWidget6(),


//           // Container(
//           //   width: double.infinity,
//           //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//           //   decoration: BoxDecoration(
//           //     color: Theme.of(context).primaryColorLight,
//           //   ),
//           //   child: Column(
//           //     children: [
//           //     Text('Payment due', style: Theme.of(context).textTheme.titleSmall),
//           //     Text('Pay now to complete the order with the guide')
//           //   ]),
//           // )
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentWidget6() {
//     return Stack(
//   clipBehavior: Clip.none,
//   children: [
//     // الخلفية الدائرية
//     Positioned(
//       top: -20,
//       right: -10,
//       child: Container(
//         width: 80,
//         height: 80,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: LinearGradient(
//             colors: [Colors.blue.shade200, Colors.blue.shade700],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.shade300.withOpacity(0.4),
//               spreadRadius: 2,
//               blurRadius: 10,
//               offset: Offset(0, 4),
//             ),
//           ],
//         ),
//       ),
//     ),
//     Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue.shade50, Colors.blue.shade100],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 10,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Row(
//               children: [
//                 Icon(Icons.payment, color: Colors.blue.shade900, size: 30),
//                 SizedBox(width: 10),
//                 Flexible(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Payment Due',
//                         style: TextStyle(
//                           color: Colors.blue.shade900,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       SizedBox(height: 5),
//                       Text(
//                         'Pay now to complete the order with the guide',
//                         style: TextStyle(
//                           // color: Colors.blue.shade700.withOpacity(0.8),
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               // اضغط لدفع الطلب
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.blue.shade900,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//             ),
//             child: Text(
//               'Pay Now',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),

//     Positioned(
//       top: -20,
//       right: -10,
//       child: Container(
//         width: 80,
//         height: 80,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           // gradient: LinearGradient(
//           //   colors: [Colors.blue.shade200, Colors.blue.shade700],
//           //   begin: Alignment.topLeft,
//           //   end: Alignment.bottomRight,
//           // ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.shade300.withOpacity(0.4),
//               spreadRadius: 2,
//               blurRadius: 10,
//               offset: Offset(0, 4),
//             ),
//           ],

          
//         ),
//         child: Icon(Icons.payment, color: Colors.grey[800], size: 30),
//       ),
//     ),
//   ],
// );

//   }

//   Widget _buildPaymentWidget5() {
//     return Stack(
//   children: [
//     // الخلفية الموجية
//     ClipPath(
//       clipper: WaveClipper(),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.only(bottom: 40, top: 20),
//         height: 100,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blue.shade900, Colors.blueAccent],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//       ),
//     ),
//     // المحتوى
//     Positioned.fill(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//         child: Row(
//           children: [
//             Icon(Icons.payment, color: Colors.white, size: 40),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     'Payment Due',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 20,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     'Pay now to complete the order with the guide',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 // تنفيذ عملية الدفع
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.white,
//                 foregroundColor: Colors.blue.shade900,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//               ),
//               child: const Text(
//                 'Pay Now',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
//   }

//   Widget _buildPaymentWidget4() {
//     return Stack(
//   clipBehavior: Clip.none,
//   children: [
//     Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.shade100.withOpacity(0.5),
//             blurRadius: 15,
//             spreadRadius: 5,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.warning_amber_rounded, color: Colors.blue.shade900, size: 30),
//               SizedBox(width: 10),
//               Text(
//                 'Payment Required!',
//                 style: TextStyle(
//                   color: Colors.blue.shade900,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Please complete the payment to proceed with your booking.',
//             style: TextStyle(
//               color: Colors.blue.shade700,
//               fontSize: 14,
//             ),
//           ),
//           SizedBox(height: 20),
//           Center(
//             child: ElevatedButton(
//               onPressed: () {
//                 // تنفيذ الدفع
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue.shade900,
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
//               ),
//               child: Text(
//                 'Pay Now',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//     Positioned(
//       top: -30,
//       left: 20,
//       child: CircleAvatar(
//         radius: 25,
//         backgroundColor: Colors.blue.shade900,
//         child: Icon(Icons.payment, size: 30, color: Colors.white),
//       ),
//     ),
//   ],
// )
// ;
//   }

//   Widget _buildPaymentWidget3() {
//     return Stack(
//   clipBehavior: Clip.none,
//   children: [
//     Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue.shade900, Colors.blue.shade700],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 15,
//             spreadRadius: 5,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             '⚠️ Payment Required!',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Complete the payment to proceed with your booking.',
//             style: TextStyle(
//               color: Colors.white70,
//               fontSize: 16,
//             ),
//           ),
//           SizedBox(height: 15),
//           ElevatedButton(
//             onPressed: () {
//               // تنفيذ الدفع
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white,
//               foregroundColor: Colors.blue.shade900,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//             ),
//             child: Text(
//               'Pay Now',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     ),
//     Positioned(
//       top: -20,
//       right: -20,
//       child: CircleAvatar(
//         radius: 40,
//         backgroundColor: Colors.white.withOpacity(0.2),
//         child: Icon(Icons.payment, size: 40, color: Colors.white),
//       ),
//     ),
//   ],
// )
// ;
//   }

//   Widget _buildPaymentWidget2() {
//     return Stack(
//   clipBehavior: Clip.none,
//   children: [
//     Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.redAccent, Colors.orangeAccent],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 15,
//             spreadRadius: 5,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             '⚠️ Payment Required!',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Complete the payment to proceed with your booking.',
//             style: TextStyle(
//               color: Colors.white70,
//               fontSize: 16,
//             ),
//           ),
//           SizedBox(height: 15),
//           ElevatedButton(
//             onPressed: () {
//               // تنفيذ الدفع
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white,
//               foregroundColor: Colors.redAccent,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//             ),
//             child: Text(
//               'Pay Now',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     ),
//     Positioned(
//       top: -20,
//       right: -20,
//       child: CircleAvatar(
//         radius: 40,
//         backgroundColor: Colors.white.withOpacity(0.2),
//         child: Icon(Icons.payment, size: 40, color: Colors.white),
//       ),
//     ),
//   ],
// )
// ;
//   }

//   Widget _buildPaymentWidget() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.redAccent, // لون خلفية بارز (احمر فاتح)
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.4),
//             spreadRadius: 2,
//             blurRadius: 10,
//             offset: Offset(0, 4), // تغيرات في موقع الظل
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Row(
//               children: [
//                 Icon(Icons.payment, color: Colors.white, size: 30), // أيقونة الدفع
//                 SizedBox(width: 10),
//                 Flexible(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Payment Due',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       SizedBox(height: 5),
//                       Text(
//                         'Pay now to complete the order with the guide',
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.8),
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               // اضغط لدفع الطلب
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white, // بديل عن primary
//               foregroundColor: Colors.redAccent, // بديل عن onPrimary
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: Text('Pay Now', style: TextStyle(fontWeight: FontWeight.bold)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class WaveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     var path = Path();
//     path.lineTo(0, size.height - 40);
//     path.quadraticBezierTo(
//         size.width / 4, size.height, size.width / 2, size.height - 40);
//     path.quadraticBezierTo(
//         size.width * 3 / 4, size.height - 80, size.width, size.height - 40);
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

