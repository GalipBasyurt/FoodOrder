import 'package:food_order/screens/main_theme/index.dart';

import '../../../../config.dart';
part 'ecommerce_home_event.dart';
part 'ecommerce_home_state.dart';

class EcommerceHomeBloc extends Bloc<EcommerceHomeEvent, EcommerceHomeState> {
  Timer? _timer;
  static const int initialHours = 15;
  static const int initialMinutes = 1;
  static const int initialSeconds = 10;
  EcommerceHomeBloc() : super(EcommerceHomeState(likedItems: {})) {
    on<TabSelectedData>((event, emit) {
      emit(state.copyWith(selectedIndexData: event.index));
    });
    on<LikeEvent>((event, emit) {
      final newLikedItems = Map<int, bool>.from(state.likedItems);
      // Toggle the like state for the specific index
      newLikedItems[event.foodindex] =
          !(newLikedItems[event.foodindex] ?? false);
      print("Updated likedItems: $newLikedItems"); // Debugging output
      // Emit a new state to trigger UI update
      emit(state.copyWith(likedItems: newLikedItems));
    });
    on<StartTimerEvent>(_onStartTimer);
    on<TickTimerEvent>(_onTickTimer);
    on<SearchCategoryEvent>((event, emit) {
      if (event.query.isEmpty) {
        emit(state.copyWith(filteredCategories: eAppArray.categoryList));
      } else {
        List<Map<String, dynamic>> matches = [];
        List<Map<String, dynamic>> others = [];

        for (var restaurant in eAppArray.categoryList!) {
          String title = restaurant["categoryName"]?.toLowerCase() ?? "";
          if (title.startsWith(event.query.toLowerCase())) {
            matches.add(restaurant);
          } else if (title.contains(event.query.toLowerCase())) {
            others.add(restaurant);
          }
        }
        emit(state.copyWith(filteredCategories: [...matches, ...others]));
      }
    });
    add(StartTimerEvent()); // Start the timer automatically
  }
  void _onStartTimer(StartTimerEvent event, Emitter<EcommerceHomeState> emit) {
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(Duration(seconds: 1), (_) => add(TickTimerEvent()));
  }

  void _onTickTimer(TickTimerEvent event, Emitter<EcommerceHomeState> emit) {
    if (state.seconds > 0) {
      emit(state.copyWith(seconds: state.seconds - 1));
    } else if (state.minutes > 0) {
      emit(state.copyWith(minutes: state.minutes - 1, seconds: 59));
    } else if (state.hours > 0) {
      emit(state.copyWith(hours: state.hours - 1, minutes: 59, seconds: 59));
    } else {
      // Reset to initial values when it reaches 00:00:00
      emit(
        EcommerceHomeState(
          hours: initialHours,
          minutes: initialMinutes,
          seconds: initialSeconds,
          likedItems: {},
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel(); // Clean up the timer
    return super.close();
  }
}
