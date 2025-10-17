import 'package:assignmentapp/constants/app_constants.dart';
import 'package:assignmentapp/models/screen_data.dart';
import 'package:assignmentapp/services/api_service.dart';
import 'package:flutter/cupertino.dart';

class FormViewModel extends ChangeNotifier{
  final ApiService _apiService = ApiService();
  List<Screen> _screen = [];
  int _currentScreenIndex = 0;
  bool _isloading = false;
  String _currentAnswer = '';
  String? _error;
  final List<UserAnswer> _userAnswer = [];
  DateTime? _selectedDate;
  DateTime? get selectDate => _selectedDate;

  List<UserAnswer> get userAnswer => _userAnswer;
  List<Screen> get screens => _screen;
  bool get isLoading => _isloading;
  String get currentAnswer => _currentAnswer;
  String? get error => _error;
  bool get hasNextScreen => _currentScreenIndex< _screen.length - 1;
  bool get hasPreviousScreen => _currentScreenIndex > 0;
  bool get isLastScreen => _currentScreenIndex == _screen.length - 1;

  Screen? get currentScreen => _currentScreenIndex < _screen.length ? _screen[_currentScreenIndex] : null;

  double get progress => _screen.isEmpty ?0.0 : (_currentScreenIndex + 1) / _screen.length;

  void _setLoading(bool loading){
    _isloading = loading;
    notifyListeners();
  }

  Future <void> loadScreens() async{
    _setLoading(true);

    _error = null;
    try{
      final response = await _apiService.getScreen();
      _screen = response.screens;
      print(_screen);
      notifyListeners();
    }catch(e){
      _error = e.toString();
      notifyListeners();
    }finally{
      _setLoading(false);
    }

  }

  void setCurrentAnswer(String answer){
    _currentAnswer = answer;
    notifyListeners();
  }

  void setSelectedDate(DateTime date){
    _selectedDate = date;
    notifyListeners();
  }

  void addAnswer(String screenName , String answer, String displayText){
    _userAnswer.removeWhere((a) => a.screenName == screenName);

    _userAnswer.add(UserAnswer(screenName: screenName, answer: answer, displayText: displayText));
    notifyListeners();
  }

  String getAnswerText(){
    if(_userAnswer.isEmpty) return '';

    final nameAnswer = _userAnswer.firstWhere((a)=> a.screenName == AppConstants.nameScreen,orElse: ()=> UserAnswer(screenName: '', answer: '', displayText: ''),);

    final genderAnswer =  _userAnswer.firstWhere((a)=> a.screenName == AppConstants.genderScreen,orElse: ()=> UserAnswer(screenName: '', answer: '', displayText: ''),);

    final dobAnswer =  _userAnswer.firstWhere((a)=> a.screenName == AppConstants.dobScreen,orElse: ()=> UserAnswer(screenName: '', answer: '', displayText: ''),);

  String result = '';

    if(nameAnswer.displayText.isNotEmpty){
      result += nameAnswer.displayText;
    }

    if(genderAnswer.displayText.isNotEmpty){
      result += genderAnswer.displayText;
    }

    if(dobAnswer.displayText.isNotEmpty){
      result += dobAnswer.displayText;
    }

    return result.trim();
  }

  bool canProceed(){
    final screen = currentScreen;
    if(screen == null) return false;

    if(screen.fields.contains(AppConstants.textField)){
      return _currentAnswer.trim().isNotEmpty;
    }else if(screen.fields.contains(AppConstants.radioField)){
      return _currentAnswer.isNotEmpty;
    }else if(screen.fields.contains(AppConstants.dateTimeField)){
      return _selectedDate != null;
    }

    return false;
  }

  void nextScreen(){
    final currentScreen = this.currentScreen;
    if(currentScreen == null) return;

    if(currentScreen.childScreen != null && _currentAnswer.isNotEmpty){
      final selectionOption = currentScreen.options?.firstWhere((option) => option.value == _currentAnswer);

    if(selectionOption?.key != null){
      final childScreens = currentScreen.childScreen?.getChildScreenByKey(selectionOption!.key!);
    if(childScreens != null && childScreens.isNotEmpty){
      screens.insertAll(_currentScreenIndex + 1, childScreens);
      notifyListeners();
    }

    }

    }
    if(hasNextScreen){
      _currentScreenIndex++;
      _currentAnswer = '';
      _selectedDate = null;
      notifyListeners();
    }
  }

  void previousScreen(){
    if(hasPreviousScreen ){
      _currentScreenIndex--;
      _currentAnswer = '';
      _selectedDate = null;
      notifyListeners();
    }

  }

  void clearError(){
    _error = null;
    notifyListeners();
  }


}