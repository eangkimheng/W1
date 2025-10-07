import 'dart:io';

List<String> split(String sentence){
  List<String> splitedToArray = [];
  for(var char in sentence.split('')){
    if(['(',')','{','}','[',']'].contains(char)){
      splitedToArray.add(char);
    }
  }
  return splitedToArray;
}

bool isBalanced(List<String> arr){
  Map<String,String> pairs = {
    ')' : '(',
    '}' : '{',
    ']' : '['
  };
  List<String> stack = [];
  for(var char in arr){
    if(['(','{','['].contains(char)){
      stack.add(char);
    }else if([')','}',']'].contains(char)){
      if(stack.isEmpty){
        return false;
      }else if(pairs[char]==stack.last){
        stack.removeLast();
      }else{
        return false;
      }
    }
  }
  return (stack.length == 0) ;
}
void main(){
  stdout.write("you can enter any sentence :");
  String? input = stdin.readLineSync();
  List<String> afterSplited = split(input!);
  bool result = isBalanced(afterSplited);
  print("the sentence $input is ${result ? "balanced": "not balanced"}");
}