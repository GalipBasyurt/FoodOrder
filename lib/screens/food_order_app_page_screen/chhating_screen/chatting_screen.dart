import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/chatting/chat_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:intl/intl.dart';
import '../../../../../config.dart';

class ChattingScreen extends StatelessWidget {
  const ChattingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    final TextEditingController controller = TextEditingController();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              ChatingWidget().chatingTopUI(context),
              Expanded(
                child: BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(10),
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        final message = state.messages[index];
                        return ChatingWidget().messageBubble(
                          context: context,
                          message: message.message,
                          time: DateFormat('hh:mm a').format(DateTime.now()),
                          isSender: message.isSender,
                          filePath: message.filePath,
                          isFile: message.isFile,
                        );
                      },
                    ).paddingSymmetric(horizontal: Sizes.s5);
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CommanTextFormFieldWidget(
                      hintText: appFonts.messageHint,
                      controller: controller,
                      suffixIcon:
                          SvgPicture.asset(
                                eSvgAssets.attachIcon,
                                height: Sizes.s18,
                                width: Sizes.s18,
                              )
                              .inkWell(
                                onTap: () async {
                                  try {
                                    final result = await FilePicker.platform
                                        .pickFiles(allowMultiple: false);
                                    if (result != null &&
                                        result.files.isNotEmpty) {
                                      final filePath = result
                                          .files
                                          .first
                                          .path!; // 👈 Full path!
                                      final fileName = result.files.first.name;
                                      context.read<ChatBloc>().add(
                                        SendFileEvent(
                                          filePath: filePath,
                                          fileName: fileName,
                                        ),
                                      );
                                    }
                                  } catch (e) {}
                                },
                              )
                              .padding(
                                left: Sizes.s20,
                                right: Sizes.s14,
                                vertical: Sizes.s14,
                              ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppRadius.r6),
                        ),
                        borderSide: BorderSide(
                          color: appColor(context).appTheme.trans,
                          width: Sizes.s2,
                        ),
                      ),
                      obscureText: false,
                      readOnly: false,
                      style: AppCss.metrophobicRegular14.textColor(
                        appColor(context).appTheme.lightText,
                      ),
                    ),
                  ),
                  Image.asset(
                        eImageAssets.sendMessageIcon,
                        height: Sizes.s50,
                        width: Sizes.s50,
                      )
                      .paddingOnly(left: Sizes.s12)
                      .inkWell(
                        onTap: () {
                          if (controller.text.isNotEmpty) {
                            context.read<ChatBloc>().add(
                              SendMessageEvent(controller.text.trim()),
                            );
                            controller.clear();
                          }
                        },
                      ),
                ],
              ).padding(horizontal: Sizes.s17, bottom: Sizes.s20),
            ],
          ),
        ),
      ),
    );
  }
}
