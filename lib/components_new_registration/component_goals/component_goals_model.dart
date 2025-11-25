import '/flutter_flow/flutter_flow_util.dart';
import 'component_goals_widget.dart' show ComponentGoalsWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class ComponentGoalsModel extends FlutterFlowModel<ComponentGoalsWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldGoalName widget.
  FocusNode? textFieldGoalNameFocusNode;
  TextEditingController? textFieldGoalNameTextController;
  String? Function(BuildContext, String?)?
      textFieldGoalNameTextControllerValidator;
  String? _textFieldGoalNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ingresa el nombre is required';
    }

    if (val.length < 3) {
      return 'Requires at least 3 characters.';
    }
    if (val.length > 40) {
      return 'Maximum 40 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^[A-Za-zÁÉÍÓÚáéíóúÑñ0-9\\s\\-]{3,40}\$').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for TextFieldTargetAmount widget.
  FocusNode? textFieldTargetAmountFocusNode;
  TextEditingController? textFieldTargetAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldTargetAmountTextControllerValidator;
  String? _textFieldTargetAmountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ingresa el monto is required';
    }

    if (val.length < 2) {
      return 'Requires at least 2 characters.';
    }
    if (val.length > 9) {
      return 'Maximum 9 characters allowed, currently ${val.length}.';
    }
    if (!RegExp('^(5[0-9]|[6-9]|[0-9]|[1-9][0-9]{2,8})\$').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for TextFieldStartDate widget.
  FocusNode? textFieldStartDateFocusNode;
  TextEditingController? textFieldStartDateTextController;
  final textFieldStartDateMask = MaskTextInputFormatter(mask: '##/##/####');
  String? Function(BuildContext, String?)?
      textFieldStartDateTextControllerValidator;
  String? _textFieldStartDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Selecciona la fecha is required';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for TextFieldDeadline widget.
  FocusNode? textFieldDeadlineFocusNode;
  TextEditingController? textFieldDeadlineTextController;
  final textFieldDeadlineMask = MaskTextInputFormatter(mask: '##/##/####');
  String? Function(BuildContext, String?)?
      textFieldDeadlineTextControllerValidator;
  String? _textFieldDeadlineTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Selecciona la fecha is required';
    }

    return null;
  }

  DateTime? datePicked2;
  // Stores action output result for [Validate Form] action in ButtonAddGoals widget.
  bool? validateFormGoals;

  @override
  void initState(BuildContext context) {
    textFieldGoalNameTextControllerValidator =
        _textFieldGoalNameTextControllerValidator;
    textFieldTargetAmountTextControllerValidator =
        _textFieldTargetAmountTextControllerValidator;
    textFieldStartDateTextControllerValidator =
        _textFieldStartDateTextControllerValidator;
    textFieldDeadlineTextControllerValidator =
        _textFieldDeadlineTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldGoalNameFocusNode?.dispose();
    textFieldGoalNameTextController?.dispose();

    textFieldTargetAmountFocusNode?.dispose();
    textFieldTargetAmountTextController?.dispose();

    textFieldStartDateFocusNode?.dispose();
    textFieldStartDateTextController?.dispose();

    textFieldDeadlineFocusNode?.dispose();
    textFieldDeadlineTextController?.dispose();
  }
}
