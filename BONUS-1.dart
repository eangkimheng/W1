import 'dart:ffi';
import 'dart:io';


class Robot{
  List<int> Position = [0,0];
  final List<String> direction = ['N','E','S','W'];
  int dirIndex = 0;
  List<int> startPos = [0,0];
  int startDir = 0;
  Robot(List<int> startPos,int startDir){
    Position = List.from(startPos);
    dirIndex = startDir;
    this.startPos = List.from(startPos);
    this.startDir = startDir;
  }

  void turnRight(){
    dirIndex = (dirIndex + 1) % 4;
  }

  void turnLeft(){
    dirIndex = (dirIndex - 1) % 4;
  }
  void moveForward(){
    switch(direction[dirIndex]){
      case 'N' :
        Position[0] -= 1;
        break;
      case 'E' :
        Position[1] += 1;
        break;
      case 'S' :
        Position[0] += 1;
        break;
      case 'W' :
        Position[1] -= 1;
        break;      
    }
  }

  String toString(){
    return "Starting at Positon : X : ${startPos[0]} Y : ${startPos[1]} Starting Direction : ${direction[startDir]} \n final Position : X : ${Position[0]} Y : ${Position[1]} final direction : ${direction[dirIndex]}";
  }

  void executeInstructions(String instru){
    for(var char in instru.split('')){
      switch(char){
        case 'L' :
          turnLeft();
          break;
        case 'R' :
          turnRight();
          break;  
        case 'A' :
          moveForward();
          break;  
      }
    }
    print(toString());
  }
}

int fromCharToInt(String direction){
  switch(direction){
    case 'N' :
      return 0;
    case 'E' :
      return 1;
    case 'S' :
      return 2;
    case 'W' :
      return 3;      
  }
  return -1;
}

bool inputDirValidation(String dir){
  if(dir != 'N' && dir != 'E' && dir != 'S' && dir != 'W'){
    print("Invalid direction input, please enter N,E,S or W");
    return false;
  }
  return true;
}

bool inputInstructionValidation(String instructions){
  for(var char in instructions.split('')){
    if(char != 'L' && char != 'R' && char != 'A'){
      print("Invalid instruction input, please enter L,R or A");
      return false;
    }
  }
  return true;
}

void main() {
  List<int> startPos = [];
  print("Please enter the starting position of the robot (X) : ");
  startPos.add(int.parse(stdin.readLineSync()!));
  print("Please enter the starting position of the robot (Y) : ");
  startPos.add(int.parse(stdin.readLineSync()!));
  String startDir = '';
  do{
    print("Please enter the starting direction of the robot (N,E,S,W) : ");
    startDir = stdin.readLineSync()!;
  }while(!inputDirValidation(startDir));
  int startDirIndex = fromCharToInt(startDir);
  var robot = Robot(startPos,startDirIndex);
  String instructions = '';
  do{
    print("please enter the instructions for the robot (L,R,A) : ");
    instructions = stdin.readLineSync()!;
  }while(!inputInstructionValidation(instructions));
  robot.executeInstructions(instructions);
}