import 'package:flutter/material.dart';

//import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Signup());
  }
}

class Signup extends StatefulWidget {
  @override
  State<Signup> createState() => SignupState();
}

class SignupState extends State<Signup> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final String registerURL = "";
  final String loginURL = "";

  //validators
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "PLEASE ENTER EMAIL";
    }
    final emailReg = RegExp('OR');
    if (!emailReg.hasMatch(value)) {
      return "Regected Expression";
    }
    return null;
  }

  String? validateID(String? value) {
    if (value == null || value.isEmpty) {
      return "PLEASE ENTER EMAIL";
    }
    if (value.length < 6) {
      return "PASSWORD TOO SHORT";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.indigo[50],
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "Creativa App",
                style: TextStyle(
                  color: Colors.indigo,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(2),
              // the white space
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(width: 2, color: Colors.indigo),
              ),
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.school_rounded,
                    color: Colors.white,
                    size: 70,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    color: Colors.white,
                    child: TextFormField(
                      validator: validateName,
                      controller: nameController, //catch the input
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person, color: Colors.indigo),
                        labelText: "Name",
                        // border: OutlineInputBorder(),
                        hintText: "Enter your name", //After click
                        // ,helperText: "Enter your name" --> under the text box
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,

                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    color: Colors.white,
                    child: TextFormField(
                      controller: idController,     //catch the input
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.badge_outlined,
                          color: Colors.indigo,
                        ),
                        labelText: "Student ID",
                        // border: OutlineInputBorder(),
                        hintText: "Enter your student ID",
                        // ,helperText: "Enter your student ID" --> under the text box
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,

                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.green[700],
                          content: Center(
                            child: Text(
                              " Registration Successful ",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );

                      String Name =nameController.text;
                      String Id =idController.text;

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home(Name,Id)),

                      );

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      maximumSize: Size(double.infinity, 55),
                    ),
                    child: Center(
                      child: Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class Home extends StatefulWidget {

  final String name ;
  final String id ;

  Home(this.name ,this. id, {super.key});


  @override
  State<Home> createState() => HomeState();
}


class HomeState extends State<Home> {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();  //To call openDrawer()

  int CurrentI =0;  //bottom navigation bar

  late final List<Widget> screens=[
     HomePage(widget.name,widget.id),Courses(),Profile(widget.name,widget.id)
  ];

  @override
  Widget build(BuildContext context) {
    AppBar applicationBar = AppBar(
      leading: IconButton(icon: Icon(Icons.menu, color: Colors.white,)
      ,onPressed: (){
        _scaffoldKey.currentState?.openDrawer();
        },),
      backgroundColor: Colors.indigo,
      title: Row(

       children: [
         SizedBox(width: 50,),
         Text(
            "Creativa App",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
        ),
      ]),
    );

    Drawer applicationDrawer = Drawer(
      child: ListView(
        padding: EdgeInsets.all(0),
        children: [
          Container(
            width: double.infinity,
            height: 180,
            color: Colors.indigo,
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Icon(Icons.person, color: Colors.indigo, size: 55),
                  ),
                  SizedBox(width: 15),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text("Id:${widget.id}", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: Colors.indigo),
            title: Text("Home"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Home(widget.name, widget.id)));
            },
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.indigo),
            title: Text("Profile"),
            //onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> Profile(widget.name, widget.id)));},
          ),
          ListTile(
            leading: Icon(Icons.school_rounded, color: Colors.indigo),
            title: Text("Courses"),
            //onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> Courses()));},
          ),
          ListTile(
            leading: Icon(Icons.error, color: Colors.indigo),
            title: Text("About"),
            onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> About()));},

          ),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.indigo),
            title: Text("Settings"),
            onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context)=> Settings()));},

          ),
          Divider(thickness: 2),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Logout"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Signup()));
            },
          ),
        ],
      ),
    );

    return Scaffold(
        key: _scaffoldKey, //musttt  -->drawer

        appBar: applicationBar, drawer: applicationDrawer,

      body:screens[CurrentI],

         //Navigation Bar-------------------------------------
        bottomNavigationBar:
        BottomNavigationBar(
            currentIndex:CurrentI,onTap: (index){
              setState(() {
                CurrentI=index;
              });}

          ,items:
       [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.school_rounded),label: "courses"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile")
       ])
    );
  }
}
class HomePage extends StatelessWidget {
  final String name;
  final String id;

  HomePage(this.name,this.id );

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.all(15)
      ,child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Welcome to Creativa App",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),)
          ,SizedBox(height: 13,)

          ,Container(height: 70,decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15))
              ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3))
            // ,boxShadow: [BoxShadow( color: Colors.black,blurRadius: 50.0,spreadRadius: 0.1,offset: Offset(0, 10))]
          )
            ,child: Row(
              children: [
                SizedBox(width: 15,),
                Container(
                  padding: EdgeInsets.all(3),
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Container(width: 10,height: 10,decoration: BoxDecoration(
                      shape: BoxShape.circle,color: Colors.indigo
                  ),child: Icon(Icons.person, color: Colors.white)),
                ),
                SizedBox(width: 15),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Hello, ${name}!",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text("Student ID:${id}", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ],),)

          ,SizedBox(height: 15,)

          ,Text("Use the menu or the bottom navigation bar to explore\nyour courses ,profile and more",style: TextStyle(color: Colors.black26),),
        ],
      ),);
  }
}

class Courses extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.all(15)
    ,child: Column(children: [

        Container(height: 80,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3))
          // ,boxShadow: [BoxShadow( color: Colors.black,blurRadius: 50.0,spreadRadius: 0.1,offset: Offset(0, 10))]
        )
          ,child: Container(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(width: 15,),
                Container(
                  padding: EdgeInsets.all(3),
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Container(width: 10,height: 10,decoration: BoxDecoration(
                      shape: BoxShape.circle,color: Colors.indigo
                  ),child: Icon(Icons.flutter_dash, color: Colors.white)),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Flutter Basics",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text("Learn the fundamentals of building\nappswith flutter", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ],),
          ),)

        ,SizedBox(height: 15,)

        ,Container(height: 80,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3))
          // ,boxShadow: [BoxShadow( color: Colors.black,blurRadius: 50.0,spreadRadius: 0.1,offset: Offset(0, 10))]
        )
          ,child: Container(padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(width: 15,),
                Container(
                  padding: EdgeInsets.all(3),
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Container(width: 10,height: 10,decoration: BoxDecoration(
                      shape: BoxShape.circle,color: Colors.indigo
                  ),child: Icon(Icons.code, color: Colors.white)),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dart Programming",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text("Understand Dart Language that\npowers Flitter ", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ],),
          ),)

        ,SizedBox(height: 15,)

        ,Container(height: 80,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3))
          // ,boxShadow: [BoxShadow( color: Colors.black,blurRadius: 50.0,spreadRadius: 0.1,offset: Offset(0, 10))]
        )
          ,child: Container(padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(width: 15,),
                Container(
                  padding: EdgeInsets.all(3),
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Container(width: 10,height: 10,decoration: BoxDecoration(
                      shape: BoxShape.circle,color: Colors.indigo
                  ),child: Icon(Icons.auto_fix_off, color: Colors.white)),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "UI UX Fundamentals",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text("Learn how to design clean and user \nfriendly interfaces", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ],),
          ),)

        ,SizedBox(height: 15,)

        ,Container(height: 80,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3))
          // ,boxShadow: [BoxShadow( color: Colors.black,blurRadius: 50.0,spreadRadius: 0.1,offset: Offset(0, 10))]
        )
          ,child: Container(padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(width: 15,),
                Container(
                  padding: EdgeInsets.all(3),
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Container(width: 10,height: 10,decoration: BoxDecoration(
                      shape: BoxShape.circle,color: Colors.indigo
                  ),child: Icon(Icons.hub, color: Colors.white)),
                ),
                SizedBox(width: 15),
                Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Git & GitHub",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text("Learn version control and how to \ncollaborate on code", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ],),
          ),)




      ],),) ;
  }
}

class Profile extends StatelessWidget{
  final String name;
  final String id;

  Profile (this.name,this.id);

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.all(15)
      ,child: Column(children: [
          Container(height: 130,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3)))
          ,child:
            Padding(
                padding: const EdgeInsets.all(30),
                child: Row(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.indigo,
                      ),
                      child: Icon(Icons.person, color: Colors.white, size: 55),
                    ),
                    SizedBox(width: 15),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text("Id:${id}"),
                      ],
                    ),
                  ],
                ),
              ),)

             ,SizedBox(height: 20,)

              ,Container(height: 140,decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(15))
            ,border: Border(right: BorderSide(color: Colors.black12,width: 1),left: BorderSide(color: Colors.black12,width: 1),top: BorderSide.none,bottom: BorderSide(color: Colors.black12,width: 3)))
          ,child:  Padding(
              padding: const EdgeInsets.all(15),child: Column(
             children: [


               Column(
          children: [

              //1
            Row(
              children: [
                Icon(Icons.person, color: Colors.indigo),
             SizedBox(width: 5),
             Text(
                  "Name:",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                Text(" ${name}", style: TextStyle(color: Colors.black)),
            ],)
            ,Divider(color: Colors.black,height: 15,thickness: 0.2,)


              //2
               ,Row(
                 children: [
                   Icon(Icons.badge_outlined, color: Colors.indigo),
               SizedBox(width: 5),
               Text(
                 "Student IDm:",
                 style: TextStyle(
                   color: Colors.black,
                   fontWeight: FontWeight.bold,
                   fontSize: 17,
                 ),
               ),
               Text(" ${id}", style: TextStyle(color: Colors.black)),
             ],)
            ,Divider(color: Colors.black,height: 15,thickness: 0.2,)

             //3
              ,Row(
                children: [
                  Icon(Icons.school_rounded, color: Colors.indigo),

            SizedBox(width: 5),
            Text(
              "Organization:",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            Text(" Creativa", style: TextStyle(color: Colors.black)),
          ]
          ,)



          ,])]
      ),) )]));
  }
}


class About extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back, color: Colors.white,)
          ,onPressed: (){
          Navigator.pop(context);
          },),
        backgroundColor: Colors.indigo,
        title: Row(

            children: [
              SizedBox(width: 80,),
              Text(
                "About",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ]),),
           body: Padding(
             padding: const EdgeInsets.all(20),
             child: Center(
               child: Column(
                 children: [

                   Container(
                     width: 100,
                     height: 100,
                     decoration: BoxDecoration(
                       color: Colors.indigo,
                       shape: BoxShape.circle,
                     ),
                     child: Center(
                       child: Icon(
                         Icons.school_rounded,
                         color: Colors.white,
                         size:70,
                       ),
                     ),
                   ),

                   SizedBox(height: 10,),
                   Text(
                     "Creativa App",
                     textAlign: TextAlign.center,
                     style: TextStyle(
                       color: Colors.black,
                       fontWeight: FontWeight.bold,
                       fontSize: 18,
                     ),
                   ),


                   SizedBox(height: 5,),
                   Center(child: Text("Learn Flutter step by step",style: TextStyle(color: Colors.black26),))

                   ,SizedBox(height: 10,),
                   Center(child: Text("Creativa App is a place where beginners learn\nthe"
                       " fundamentals of mobile app development using\nFlutter and Dart. "
                       "Our courses are designed to be\nsimple, practical, and easy to "
                       "follow, helping students\nbuild real projects from day one while"
                       " learning core\nconcepts such as widgets, navigation, state"
                       " management,and clean project structure",textAlign: TextAlign.center,style: TextStyle(color: Colors.black),))
                   
                 ],
               ),
             ),
           ),

      
    );
  }
}


class Settings extends StatefulWidget{
  @override
  State<Settings> createState()=> SettingsState();
}
class SettingsState extends State<Settings>{

  bool DMisSwitched =false ;
  bool Notify =true ;



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back, color: Colors.white,)
          ,onPressed: (){
            Navigator.pop(context);
          },),
        backgroundColor: Colors.indigo,
        title: Row(

            children: [
              SizedBox(width: 60,),
              Text(
                "Settings",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ]),),

      body:
        Column(
          children: [
            Container(padding: EdgeInsets.all(15),
            child: Row(
              children: [

                Icon(Icons.dark_mode_rounded, color: Colors.indigo, size: 40),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Dark Mode",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),SizedBox(height: 3),
                Text("Enable dark theme "),
              ],
            ),

                SizedBox(width: 90),
                Switch(value: DMisSwitched, onChanged: (value) {
                  setState((){
                    DMisSwitched =value;
                  });
                })

              ],
            ),),
            Divider(color: Colors.black,height: 20,thickness: 0.2,),

            //2

            Container(padding: EdgeInsets.all(15),
              child: Row(
                children: [

                  Icon(Icons.notifications, color: Colors.indigo, size: 40),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Notifications",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),SizedBox(height: 3),
                      Text("Recieve updates from the \ntraining center "),
                    ],
                  ),

                  SizedBox(width: 53),
                  Switch(value: Notify, onChanged: (value) {
                    setState((){
                      Notify =value;
                    });
                  })

                ],
              ),),
          ],
        )

    );
  }
}


/*
REQUEST HANDLING AND RESPONSE------------------------------
//Future<void>CreateAccount() async{

  final response = await http.post();
}


TRY CATCH--------------------------------------------------
try{
final response = await http.post();
if (response.statusCode ==200)
{
  return"success";
}else{
  response.statusCode;
}
}
catch(e){
  response.statusCode;
}
*/

/* body--> json code (java script object notation)
 map{
 "key":"value"             --> Can't duplicate key
 }
 dart --> json            json encode
 json --> dart            json decode

 http --> request
*/
