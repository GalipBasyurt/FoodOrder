import 'dart:io';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../config.dart';

class ChatingWidget {
  Widget messageBubble({
    required BuildContext context,
    required String message,
    required String time,
    required bool isSender,
    String? filePath,
    bool isFile = false,
  }) {
    return Row(
      mainAxisAlignment: isSender
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isSender) const SizedBox(width: 5),
        Column(
          crossAxisAlignment: isSender
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                isSender
                    ? Image.asset(
                        eImageAssets.messageTriangle,
                        height: Sizes.s10,
                        width: Sizes.s10,
                      )
                    : SizedBox.shrink(),
                Container(
                  padding:
                      isFile && filePath != null && File(filePath).existsSync()
                      ? EdgeInsets.symmetric(
                          horizontal: Sizes.s2,
                          vertical: Sizes.s2,
                        )
                      : EdgeInsets.symmetric(
                          horizontal: Sizes.s12,
                          vertical: Sizes.s8,
                        ),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width / 1.6,
                  ),
                  decoration: BoxDecoration(
                    color: isSender
                        ? appColor(context).appTheme.foodPrimaryColor
                        : appColor(context).appTheme.dividerClr,
                    borderRadius: BorderRadius.circular(AppRadius.r6),
                  ),
                  child:
                      isFile && filePath != null && File(filePath).existsSync()
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if ((filePath.endsWith('.jpg') ||
                                    filePath.endsWith('.jpeg') ||
                                    filePath.endsWith('.png')) &&
                                File(filePath).existsSync())
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r4,
                                ),
                                child: Image.file(
                                  File(filePath),
                                  width: Sizes.s100,
                                  height: Sizes.s100,
                                  fit: BoxFit.cover,
                                ),
                              )
                            else
                              Row(
                                children: [
                                  Icon(
                                    Icons.insert_drive_file,
                                    color: Colors.black,
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: TextWidgetsCommon(
                                      text: message,
                                      style: AppCss.metrophobicRegular14
                                          .textColor(
                                            appColor(context).appTheme.darkText,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        )
                      // Otherwise, if it’s just a text message
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidgetsCommon(
                              text: message,
                              style: AppCss.metrophobicRegular14.textColor(
                                appColor(context).appTheme.darkText,
                              ),
                            ),
                          ],
                        ),
                ),
                isSender
                    ? SizedBox.shrink()
                    : Image.asset(
                        eImageAssets.grayTriangle,
                        height: Sizes.s10,
                        width: Sizes.s10,
                      ),
              ],
            ),
            const SizedBox(height: 4),
            TextWidgetsCommon(
              text: time,
              style: AppCss.metrophobicRegular14.textColor(
                appColor(context).appTheme.darkText,
              ),
            ),
          ],
        ),
      ],
    ).paddingSymmetric(vertical: Sizes.s15, horizontal: Sizes.s1);
  }

  Widget chatingTopUI(context) {
    return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  isArabic(context)
                      ? eImageAssets.rightArrow
                      : eImageAssets.backArrow,
                  color: appColor(context).appTheme.darkText,
                  height: Sizes.s24,
                  width: Sizes.s24,
                ).inkWell(onTap: () => route.pop(context)),
                Image.asset(
                  eImageAssets.chatPeopleImg,
                  height: Sizes.s36,
                  width: Sizes.s36,
                ).paddingOnly(right: Sizes.s9, left: Sizes.s10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextWidgetsCommon(
                      text: language(context, appFonts.jennyWilson),
                      style: AppCss.metrophobicSemiBold16.textColor(
                        appColor(context).appTheme.darkText,
                      ),
                    ).paddingOnly(bottom: Sizes.s5),
                    TextWidgetsCommon(
                      text: language(context, appFonts.online),
                      style: AppCss.metrophobicRegular14.textColor(
                        appColor(context).appTheme.lightText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SvgPicture.asset(
              eSvgAssets.callIconChat,
              height: Sizes.s24,
              width: Sizes.s24,
            ).inkWell(
              onTap: () async {
                final Uri phoneUri = Uri.parse(
                  'tel:+1234567890',
                ); // Convert String to Uri
                await launchUrl(phoneUri);
              },
            ),
          ],
        )
        .padding(top: Sizes.s5, horizontal: Sizes.s15)
        .decorated(
          color: appColor(context).appTheme.white,
          border: Border.all(color: appTheme.trans, width: 0.1),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(211, 209, 216, 0.25),
              blurRadius: 30,
              offset: Offset(15, 15),
            ),
          ],
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(Sizes.s15),
            bottomRight: Radius.circular(Sizes.s15),
          ),
        )
        .height(Sizes.s75);
  }
}
