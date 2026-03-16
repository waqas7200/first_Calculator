import 'package:calculator_app/utils/constants/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  String userInput="";
  String result="0";

  List<String>buttons=[
    'AC',
    '(',
    ')',
    '/',
    '7',
    '8',
    '9',
    '*',
    '4',
    '5',
    '6',
    '+',
    '1',
    '2',
    '3',
    '-',
    'C',
    '0',
    '.',
    '=',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.maincolor,
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height/3.5,
            child: Padding(
              padding: const EdgeInsets.only(right: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                   padding: EdgeInsets.all(15),
                    alignment: Alignment.centerRight,
                    child: Text(
                    userInput,
                      style: TextStyle(
                        fontSize: 32,
                        //fontWeight: FontWeight.w200,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  Container(
                   padding: EdgeInsets.all(10),
                    alignment: Alignment.centerRight,
                    child: Text(
                     result,
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: Divider(),
          ),
          Expanded(child:
          Container(
            padding: EdgeInsets.all(10),
            child: GridView.builder(
              itemCount: buttons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (BuildContext context,int index){
                return CustomButton(buttons[index]);
                }),
          )
          ),
        ],
      ),
    );
  }
  Widget CustomButton(String text){
    return InkWell(
      splashColor: AppColors.splashcolor,
      onTap: (){
        setState(() {
          handleButtons(text);
        });
      },
      child: Ink(
        decoration: BoxDecoration(
          color:getBcolor(text),
          borderRadius: BorderRadius.circular(10),
          boxShadow:[
            BoxShadow(
                color: Colors.white.withOpacity(0.1),
              blurRadius: 4,
              spreadRadius: 0.5,
              offset: Offset(-3, -3),

            ),
          ]
        ),
        child: Center(child: Text(text,style: TextStyle(
          fontSize: 30,
          color:getcolor(text) ,
          fontWeight: FontWeight.bold,

        ),),),
      ),
    );
  }
  getcolor(String text){
    if(
        text=="/"||
        text=="*"||
        text=="+"||
        text=="-"||
        text=="C"||
        text=="("||
        text==")"){
      return Color.fromARGB(255, 252,100, 100);}
    return AppColors.white;
  }
  getBcolor(String text){
    if(text=="AC")
       {
      return Color.fromARGB(255, 252,100, 100);}
    if(text=="=")
    {
      return Color.fromARGB(255, 104,204, 159);}
    return AppColors.maincolor;
  }

  handleButtons(String text){
    if(text=="AC")
      {
        userInput="";
        result="0";
        return;
      }
    if(text=="C")
    {
      if(userInput.isNotEmpty){
        userInput=userInput.substring(0,userInput.length-1);
        return;
      }else{
        return null;
      }
    }
    if(text=="="){
      result=calculate();
      userInput=result;
      if(userInput.endsWith(".0")) {
        userInput = userInput.replaceAll(".0", "");
        return;
      }

      if(result.endsWith(".0")){
        result =result.replaceAll(".0", "");
        return;
      }
      return;
    }
    userInput=userInput+text;
  }
  String calculate() {
    try {
      var exp = Parser().parse(userInput);
      var evaluation = exp.evaluate(EvaluationType.REAL, ContextModel());

      // 1. Pehle check karein ke kya result ek mukammal number (Integer) hai
      // Agar 5.0 hai to sirf 5 dikhaye
      if (evaluation % 1 == 0) {
        return evaluation.toInt().toString();
      }

      // 2. Agar decimal mein hai, to toStringAsFixed(2) use karein
      // Isse 3.3333333 ban jayega 3.33
      String finalResult = evaluation.toStringAsFixed(2);

      return finalResult;
    } catch (e) {
      return "Error";
    }
  }

  // String calculate(){
  //   try{
  //     var exp=Parser().parse(userInput);
  //     var evalution=exp.evaluate(EvaluationType.REAL, ContextModel());
  //     return evalution.toString();
  //   }
  //   catch(e){
  //     return "Error";
  //   }
  // }
}
