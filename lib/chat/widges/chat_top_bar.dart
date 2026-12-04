import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../chat_colors.dart';
import 'chat_cached_image.dart';


class ChatTopBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatTopBar({
    super.key,
    required this.title,
    // required this.services,
    this.image,
    this.onTap,
  });

  final String title;
  final String? image;
  final void Function()? onTap;
  // final List<Map<String, dynamic>> services;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      color: Theme.of(context).primaryColor,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  child: const Icon(
                    Icons.chevron_left_rounded,
                    color: ChatColors.white,
                    size: 35,
                  ),
                  onTap: () => Get.back(),
                ),
                const SizedBox(width: 10),
                
                Flexible(
                  child: InkWell(
                    onTap: onTap,
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: AppCachedProfileImage(
                            fullName: title,
                            imageUrl: image,
                            width: 40,
                            height: 40,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          // Add Expanded here to make sure the content wraps within the available space
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    // Ensure long text does not overflow
                                    child: GestureDetector(
                                      child: Text(
                                        title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: ChatColors.white,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 1),
                                ],
                              ),
            
                              // if (services.isNotEmpty)
                              //   Builder(
                              //     builder: (context) {
                              //       List<String> servicesNames = services.map<String>((e) => e['name']).toList();
                                    
                              //       final combinedServicesNames= servicesNames.join(', ');
                                
                              //       return Text(
                              //         'Services: $combinedServicesNames',
                              //         // style: CTextStyles.font12GrayRegular,
                              //         maxLines: 1,
                              //         overflow: TextOverflow.ellipsis,
                              //       );
                              //     },
                              //   ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),              
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 4);
}
