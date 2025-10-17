import 'package:assignmentapp/constants/app_constants.dart';
import 'package:assignmentapp/models/screen_data.dart';
import 'package:assignmentapp/viewmodels/form_viewmodel.dart';
import 'package:assignmentapp/widgets/custom_date_picker.dart';
import 'package:assignmentapp/widgets/custom_radio_widget.dart';
import 'package:assignmentapp/widgets/custom_textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<FormViewModel>().loadScreens();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _textEditingController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Consumer<FormViewModel>(builder: (context, viewModel, child){
         if(viewModel.isLoading){
           return Center(child: CircularProgressIndicator());
         }
         if(viewModel.error != null){
           return Center(
             child: Column(
               children: [
                 Text(viewModel.error!),
               ],
             ),
           );
         }
         if(viewModel.screens.isEmpty){
           return Center(
             child: Text("No Screen"),
           );
         }
         final currentScreen = viewModel.currentScreen!;
      
         return _buildScreenContent(
           context, viewModel , currentScreen
         );
        }),
      ),
    );
  }

  Widget _buildScreenContent(BuildContext context, FormViewModel model, Screen screenData){
    return Column(
      children: [

        _buildHeader(
          context, model, screenData
        ),

        Expanded(child: _buildMainContent(context, model, screenData)),

        _buildBottomButton(context, model, screenData)
      ],
    );
  }

  Widget _buildHeader(BuildContext context, FormViewModel model, Screen screenData) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 24.0,
        vertical: 20.0
      ),
      child: Column(
        children: [
          if(model.hasPreviousScreen)
            Row(
              children: [
                IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.arrow_back,
                    color: Colors.white,))
              ],
            ),
          Text(AppConstants.appTitle,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500
          ),),
          SizedBox(height: 8,),


          Text(screenData.heading,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500
          ),)
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, FormViewModel model, Screen screenData){
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        )
      ),
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(model.getAnswerText().isNotEmpty)...[
              Container(
                padding: EdgeInsets.all(16),
                child: Text(model.getAnswerText(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400
                ),),
              )
            ],
            Text(
              screenData.question,
              style: TextStyle(
                  fontSize: 28,
                  color: Color(0xffFBAA29),
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 24,),

            Expanded(child:_buildField(
                context, model , screenData
            ))
          ],


        ),
      ),
    );
  }

  Widget _buildField(BuildContext context, FormViewModel model, Screen screenData){
    if(screenData.fields.contains(AppConstants.textField)){
      return CustomTextfeildWidget(focusNode: _focusNode,
          textEditingController: _textEditingController,
          onChanged: (v) => model.setCurrentAnswer(v), hintText: screenData.hintText??"");
    }else if(screenData.fields.contains(AppConstants.radioField)){
      return CustomRadioWidget(options: screenData.options??[], onChanged: (v)=> model.setCurrentAnswer(v));
    }else if(screenData.fields.contains(AppConstants.dateTimeField)){
      return CustomDatePicker(
        selectedDate: model.selectDate,
        onDateSelected: (date) => model.setSelectedDate(date),);
    }

    return const SizedBox.shrink();
  }


  Widget _buildBottomButton(BuildContext context, FormViewModel model, Screen screenData){
    return Container(
      padding: EdgeInsets.all(24),
      color: Colors.white,
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
            onPressed: model.canProceed() ? () =>
            handleNext(context, model, screenData) : null,

            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text(model.isLastScreen ?
            AppConstants.submitButton : AppConstants.nextButton,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
              color: Colors.black),)),
      ),
    );
  }

  void handleNext(BuildContext context, FormViewModel model, Screen screenData){
    String answer = '';
    String displayText = '';

    if(screenData.fields.contains(AppConstants.textField)){
      answer = model.currentAnswer;
      displayText = '${screenData.question} $answer';

    }else if(screenData.fields.contains(AppConstants.radioField)){
      final selectionOption = screenData.options?.firstWhere((o)=> o.value == model.currentAnswer);
      answer = model.currentAnswer;
      displayText = '${screenData.question} ${selectionOption?.text ?? answer}';
    }else if(screenData.fields.contains(AppConstants.dateTimeField)){

      if(model.selectDate != null){
        answer = DateFormat(
          AppConstants.dateFormat,

        ).format(model.selectDate!);
        displayText = '${screenData.question} $answer';
      }
    }

    model.addAnswer(screenData.screenName, answer, displayText);

    if(model.isLastScreen){
      print("summery screeen");
    }else{
      model.nextScreen();
    }
  }
}
