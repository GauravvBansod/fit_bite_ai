import 'package:fit_bite_ai/common/app_colors.dart';
import 'package:fit_bite_ai/common/app_text_style.dart';
import 'package:fit_bite_ai/common/comman.dart';
import 'package:fit_bite_ai/common/widgets/app_image_picker.dart';
import 'package:fit_bite_ai/pages/home/data/model/meal_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO: replace with real data from your provider/bloc
  final double caloriesConsumed = 1340;
  final double caloriesGoal = 2000;
  final double protein = 72;
  final double carbs = 140;
  final double fat = 48;
  final double fiber = 18;
  final now = DateTime.now();
  late final formattedDate ;

  double get _progress =>
      (caloriesConsumed / caloriesGoal).clamp(0.0, 1.0);

  @override
  void initState() {
    formattedDate =
    '${weekday(now.weekday)}, ${month(now.month)} ${now.day}';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            /// Header section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formattedDate,
                      style: AppTextStyles.heading3.copyWith(
                        color: AppColors.grey100
                      ),
                    ),
                    const SizedBox(height: 2),
                     Text(
                      'Hi, Alex',
                      style: AppTextStyles.displayLarge.copyWith(
                          color: AppColors.textWhite
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 23,
                  backgroundColor: AppColors.textWhite,
                  child:  Text(
                    'A',
                    style: AppTextStyles.heading1.copyWith(
                      fontSize: 20
                    ),
                  ),
                ),
              ],
            ),
             SizedBox(height: screenSize.height / 25),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.grey50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.textWhite),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: screenSize.width / 5,
                        height: screenSize.width / 5,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: screenSize.width / 5,
                              height: screenSize.width / 5,
                              child: CircularProgressIndicator(
                                value: _progress,
                                strokeWidth: 7,
                                backgroundColor: const Color(0xFFF7F7F5),
                                valueColor: const AlwaysStoppedAnimation(Color(0xFFD85A30)),
                              ),
                            ),
                            Text(
                              '${(_progress * 100).round()}%',
                              style: AppTextStyles.heading1,
                            ),
                          ],
                        ),
                      ),
                       SizedBox(width: screenSize.width / 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Calories today',
                              style: AppTextStyles.heading3
                            ),
                            const SizedBox(height: 2),
                            RichText(
                              text: TextSpan(
                                style: DefaultTextStyle.of(context).style,
                                children: [
                                  TextSpan(
                                    text: '${caloriesConsumed.toInt()}',
                                    style: AppTextStyles.heading1,
                                  ),
                                  TextSpan(
                                    text: ' / ${caloriesGoal.toInt()} kcal',
                                    style: AppTextStyles.labelMedium.copyWith(color: AppColors.textHint),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _macroStat('Protein', protein),
                      _macroStat('Carbs', carbs),
                      _macroStat('Fat', fat),
                      _macroStat('Fiber', fiber),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: screenSize.height / 25),
            _scanButton(context),
            SizedBox(height: screenSize.height / 32),
            _todaysMealsSection(),
          ],
        ),
      ),
    );
  }

  Widget _macroStat(String label, double grams) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.textHint
          )),
          const SizedBox(height: 2),
          Text('${grams.toInt()}g', style: AppTextStyles.labelLarge.copyWith(
            fontSize: 20
          )),
        ],
      ),
    );
  }

  Widget _scanButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: AppImagePicker(),
    );
  }

  Widget _todaysMealsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Text("Today's meals", style: AppTextStyles.labelLarge.copyWith(color: AppColors.textWhite),),
            GestureDetector(
              onTap: () {
                // TODO: navigate to History tab
              },
              child:  Text('See all', style: AppTextStyles.labelMedium.copyWith(color: AppColors.info)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (todaysMeals.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text('No meals logged yet today.', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          )
        else
          ...todaysMeals.map(_mealTile),
      ],
    );
  }

  Widget _mealTile(Meal meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.dinner_dining, size: 30, color: Colors.grey.shade600),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                Text(meal.time, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
              ],
            ),
          ),
          Text('${meal.calories} kcal', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

}
