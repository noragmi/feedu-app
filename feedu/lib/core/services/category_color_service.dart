import 'package:flutter/material.dart';
import 'package:feedu/core/common/enums/task_category.dart';

class CategoryColorService {
  CategoryColorService._();
  //This method returns the appropriate category color
  static Color getColor(TaskCategory category) {
    return switch (category) {
      TaskCategory.dailyLab => Colors.blue,
      TaskCategory.weekendProject => Colors.orange,
      TaskCategory.assignment => Colors.purple,
      TaskCategory.capstone => Colors.red,
      TaskCategory.finalProject => Colors.deepOrange,
      TaskCategory.exam => Colors.indigo,
    };
  }
}
