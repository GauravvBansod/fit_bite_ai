import 'package:fit_bite_ai/pages/home/data/model/meal_model.dart';


final List<Meal> todaysMeals = const [
  Meal(name: 'Grilled chicken bowl', time: '1:20 pm', calories: 540 ),
  Meal(name: 'Avocado toast', time: '9:05 am', calories: 310, ),
];

String weekday(int day) =>
    const ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][day - 1];

String month(int month) => const [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
][month - 1];