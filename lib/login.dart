


import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskmanager/model/task.dart';
import 'package:taskmanager/main.dart';


final _firebase = FirebaseAuth.instance;
class Authscreen extends StatefulWidget{
  const Authscreen({super.key});


@override
  State<Authscreen> createState() {
  return __Authscreen();
    


  }
}
class __Authscreen extends State<Authscreen>{
final _formkey = GlobalKey<FormState>();

  var _islogin = true;
  var _enteredemail;
  var _enteredpassword;

  void _submit() async{
   final isvalid =  _formkey.currentState!.validate(); // it cannot be null

if(!isvalid ){
  return;
}


if(isvalid){
  _formkey.currentState!.save();
  try{
  if(_islogin){
    final UserCredential= await _firebase.signInWithEmailAndPassword
    (email: _enteredemail, password: _enteredpassword);
    //log user in
  }
  else{

    final UserCredential = await _firebase.createUserWithEmailAndPassword(
      email: _enteredemail, password: _enteredpassword);
  }}
     on FirebaseAuthException catch (error){
      if(error.code == 'email already in use'){
        //..
      }
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message ?? 'Authentication failed.'),
        ),
        );
     
    }
  

}
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:Theme.of(context).colorScheme.primary,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                
                margin: EdgeInsets.only(
                  top: 30,
                   bottom: 30,
                  left:20,
                  right: 20,
                ),
              ),
              Text('Task Manager',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 35,
                color: const Color.fromARGB(255, 157, 170, 158),
              ),
  
),
              
              Card(
                margin: const EdgeInsets.all(18),
                child: SingleChildScrollView(
child: Padding(
  padding: const EdgeInsets.all(16),
    child: Form(
      key: _formkey,
      child:Column(
        mainAxisSize: MainAxisSize.min,
        children: [
TextFormField(
  style: TextStyle(
    color: Colors.black,
  ),
  decoration: const InputDecoration(
    labelText: 'Email Address'
  ),
  keyboardType: TextInputType.emailAddress,
  autocorrect: false,
  textCapitalization: TextCapitalization.none,
  validator: (value){
    if(value == null|| value.trim().isEmpty || !value.contains('@'))
    {
      return 'Please enter a valid email address.';
    }
    return null;
  },
  onSaved: (value){
    _enteredemail=value!;
  },
),
TextFormField(
  style: TextStyle(
    color: Colors.black,
  ),
  decoration: const InputDecoration(
    labelText: 'Password'),
  obscureText: true,
  validator: (value){
    if(value == null|| value.trim().length <6 ){
  return ' Password must be atleast 6 characters';}
  
  return null;
  },
 onSaved: (value){
    _enteredpassword=value!;
 }
  ),
const SizedBox(height: 12,),
ElevatedButton(onPressed: _submit,
style:ElevatedButton.styleFrom(
  backgroundColor:Theme.of(context).colorScheme.primaryContainer), 

 child:  Text(_islogin?'Login':'SignUp')
 ),
 TextButton(onPressed: (){setState(() {
  _islogin=!_islogin;
});},
  child: Text( _islogin?'Create an account': 'I already have an account. '),
  ),


       ],
 )
  )
  
  ),


                ),
            
              )
            ],
          )
        ),
      ),
    );
    
  }


}