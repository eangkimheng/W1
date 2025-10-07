void main() {
  // List of student scores
  List<int> scores = [45, 67, 82, 49, 51, 78, 92, 30];

  // You code
var passedexam = scores.where((score)=> score >= 50);
print(passedexam.toList());
print("Student passedexam: ${passedexam.length}");
}