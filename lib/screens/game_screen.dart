import 'package:flutter/material.dart';
import '../data/levels.dart';
import '../services/progress_service.dart';

class GameScreen extends StatefulWidget {
  final int levelNumber;
  const GameScreen({super.key,required this.levelNumber});

  @override
  State<GameScreen> createState()=>_GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late int bluePosition;
  late int pinkPosition;
  late int blueTarget;
  late int pinkTarget;
  late List<int> obstacles;

  int moves=0;
  int selectedPlayer=0;

  int get gridSize{
    if(widget.levelNumber<=20)return 4;
    if(widget.levelNumber<=50)return 5;
    if(widget.levelNumber<=100)return 6;
    return 7;
  }

  @override
  void initState(){
    super.initState();
    final level=levels[(widget.levelNumber-1)%levels.length];
    bluePosition=level.blueStart;
    pinkPosition=level.pinkStart;
    blueTarget=level.blueTarget;
    pinkTarget=level.pinkTarget;
    obstacles=level.obstacles;
  }

  void restartLevel(){
    final level=levels[(widget.levelNumber-1)%levels.length];
    setState((){
      bluePosition=level.blueStart;
      pinkPosition=level.pinkStart;
      moves=0;
      selectedPlayer=0;
    });
  }

  Future<void> checkWin()async{
    if(bluePosition==blueTarget&&pinkPosition==pinkTarget){
      await ProgressService.unlockNextLevel(widget.levelNumber);
      if(!mounted)return;

      showDialog(
        context: context,
        builder:(_)=>AlertDialog(
          title:const Text('Level Complete! 🎉'),
          content:Text('Solved in $moves moves'),
          actions:[
            TextButton(
              onPressed:(){
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child:const Text('Continue'),
            ),
          ],
        ),
      );
    }
  }

  void movePlayers(int direction){
    int newBlue=bluePosition;
    int newPink=pinkPosition;

    switch(direction){
      case 0:
        if(bluePosition%gridSize!=0)newBlue--;
        if(pinkPosition%gridSize!=gridSize-1)newPink++;
        break;

      case 1:
        if(bluePosition%gridSize!=gridSize-1)newBlue++;
        if(pinkPosition%gridSize!=0)newPink--;
        break;

      case 2:
        if(bluePosition>=gridSize)newBlue-=gridSize;
        if(pinkPosition<gridSize*(gridSize-1))newPink+=gridSize;
        break;

      case 3:
        if(bluePosition<gridSize*(gridSize-1))newBlue+=gridSize;
        if(pinkPosition>=gridSize)newPink-=gridSize;
        break;
    }

    if(!obstacles.contains(newBlue))bluePosition=newBlue;
    if(!obstacles.contains(newPink))pinkPosition=newPink;

    setState((){
      moves++;
      selectedPlayer=0;
    });

    checkWin();
  }

  void showMoveOptions(){
    showModalBottomSheet(
      context: context,
      builder:(_)=>SizedBox(
        height:100,
        child:Row(
          mainAxisAlignment:MainAxisAlignment.spaceEvenly,
          children:[
            IconButton(onPressed:(){Navigator.pop(context);movePlayers(0);},icon:const Icon(Icons.arrow_left,size:40)),
            IconButton(onPressed:(){Navigator.pop(context);movePlayers(2);},icon:const Icon(Icons.arrow_upward,size:40)),
            IconButton(onPressed:(){Navigator.pop(context);movePlayers(3);},icon:const Icon(Icons.arrow_downward,size:40)),
            IconButton(onPressed:(){Navigator.pop(context);movePlayers(1);},icon:const Icon(Icons.arrow_right,size:40)),
          ],
        ),
      ),
    );
  }

  Widget buildTile(int index){
    if(index==bluePosition){
      return GestureDetector(
        onTap:showMoveOptions,
        child:Padding(
          padding:const EdgeInsets.all(6),
          child:Image.asset('assets/images/blue_player.png'),
        ),
      );
    }

    if(index==pinkPosition){
      return Padding(
        padding:const EdgeInsets.all(6),
        child:Image.asset('assets/images/pink_player.png'),
      );
    }

    if(index==blueTarget||index==pinkTarget){
      return Padding(
        padding:const EdgeInsets.all(6),
        child:Image.asset('assets/images/target.png'),
      );
    }

    if(obstacles.contains(index)){
      return Padding(
        padding:const EdgeInsets.all(6),
        child:Image.asset('assets/images/obstacle.png'),
      );
    }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title:Text('Level ${widget.levelNumber}'),
        actions:[
          IconButton(
            icon:const Icon(Icons.refresh),
            onPressed:restartLevel,
          ),
        ],
      ),
      body:Column(
        children:[
          const SizedBox(height:10),
          Text('Moves: $moves',style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
          const SizedBox(height:10),
          Center(
            child:SizedBox(
              height:320,
              width:320,
              child:GridView.builder(
                physics:const NeverScrollableScrollPhysics(),
                itemCount:gridSize*gridSize,
                gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:gridSize,
                ),
                itemBuilder:(context,index){
                  return Container(
                    margin:const EdgeInsets.all(2),
                    decoration:BoxDecoration(
                      color:Colors.blueGrey,
                      border:Border.all(color:Colors.white),
                    ),
                    child:buildTile(index),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}