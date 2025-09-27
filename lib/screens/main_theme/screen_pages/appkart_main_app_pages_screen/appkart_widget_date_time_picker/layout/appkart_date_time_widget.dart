import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:intl/intl.dart';
import '../../../../../../config.dart';

class AppkartDateTimeWidget {
  Future<DateTime?> datePicker(context, date) {
    return showDatePicker(
      context: context,
      initialDate: date ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: appTheme.appkartBottomColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: appTheme.appkartBottomColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  Future<TimeOfDay?> timePicker(context, time) {
    return showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: appTheme.appkartBottomColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: appTheme.appkartBottomColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  Widget TimeDatePicker(context, date, selectedDate) {
    return CommanButton(
      color: appTheme.appkartBtnColor,
      style: AppCss.interMedium15.textColor(
        appTheme.blogNotificationTitleColor,
      ),
      text: appkartMainFont.openDateTimePicker,
      onTap: () async {
        DateTime? picked = await AppkartDateTimeWidget().datePicker(
          context,
          date,
        );
        if (picked != null) {
          selectedDate.value = picked;
          print("Selected Date: ${picked.toString()}");
        }
        if (picked == null) return;
        TimeOfDay? pickedTime = await AppkartDateTimeWidget().timePicker(
          context,
          date,
        );
        if (pickedTime != null) {
          print("Selected Time: ${pickedTime.format(context)}");
        }
        DateTime finalDateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          pickedTime!.hour,
          pickedTime.minute,
        );
        String formatted = DateFormat('yyyy-MM-dd H:mm').format(finalDateTime);
        print("Formatted DateTime: $formatted");
      },
    );
  }
}
