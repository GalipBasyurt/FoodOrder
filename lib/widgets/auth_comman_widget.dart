import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/password_visibility_bloc/password_visibility_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/chatting_comman_title_with_textformField.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class AuthCommanWidget {
  Widget titleSubTitleSpUi(context, title, subTitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VSpace(Insets.i20),
        TextWidgetsCommon(
          text: title ?? chattingFont.createNewAccount,
          style: AppCss.manropeBold22
              .textHeight(1.7)
              .letterSpace(0.8)
              .textColor(appColor(context).appTheme.chattingDarkColor),
        ),
        TextWidgetsCommon(
          text: subTitle ?? chattingFont.maidIdOrPhone,
          style: AppCss.manropeRegular16
              .letterSpace(0.3)
              .textColor(appTheme.chattingTextColor),
        ),
        VSpace(Insets.i20),
      ],
    );
  }

  Widget loginTextFormFieldUI(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ChattingCommanTitleWithTextformfield(
          titleText: chattingFont.chattingUsername,
          hintText: language(context, chattingFont.usernameHint),
        ),
        BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
          builder: (context, state) {
            return ChattingCommanTitleWithTextformfield(
              obscureTexts: state.isObscured,
              sufixIcon: GestureDetector(
                onTap: () => context.read<PasswordVisibilityBloc>().add(
                  ShowPassword("password"),
                ),
                child: Image.asset(
                  state.isObscured
                      ? hotelImageAssets.inVisiblePwd
                      : hotelImageAssets.visiblePwd,
                  height: Sizes.s20,
                  width: Sizes.s20,
                ).padding(vertical: Sizes.s15, right: Sizes.s8),
              ),
              titleText: chattingFont.password,
              hintText: language(context, chattingFont.passwordHint),
            );
          },
        ),
      ],
    );
  }
}
