num average(List<int> marks) {
  var sum = 0;
  for (final m in marks) {
    sum += m;
  }
  return sum / marks.length;
}

// only change the function type from void to num
void main() {
  final marks = [72, 85, 91];
  final result = average(marks);
  print('Students: ${marks.length}');
  print('Average: ${result.toStringAsFixed(1)}');
}
