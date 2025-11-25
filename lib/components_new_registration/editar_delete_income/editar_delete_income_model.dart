import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_delete_income_widget.dart' show EditarDeleteIncomeWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditarDeleteIncomeModel
    extends FlutterFlowModel<EditarDeleteIncomeWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownIncomeCategory widget.
  String? dropDownIncomeCategoryValue;
  FormFieldController<String>? dropDownIncomeCategoryValueController;
  // State field(s) for TextFieldIncomeAmount widget.
  FocusNode? textFieldIncomeAmountFocusNode;
  TextEditingController? textFieldIncomeAmountTextController;
  String? Function(BuildContext, String?)?
      textFieldIncomeAmountTextControllerValidator;
  String? _textFieldIncomeAmountTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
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

  // State field(s) for TextFieldIncomeDate widget.
  FocusNode? textFieldIncomeDateFocusNode;
  TextEditingController? textFieldIncomeDateTextController;
  final textFieldIncomeDateMask = MaskTextInputFormatter(mask: '##/##/####');
  String? Function(BuildContext, String?)?
      textFieldIncomeDateTextControllerValidator;
  String? _textFieldIncomeDateTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Selecciona la fecha is required';
    }

    return null;
  }

  DateTime? datePicked;
  // Stores action output result for [Validate Form] action in ButtonEditar widget.
  bool? validateFormGastos;

  @override
  void initState(BuildContext context) {
    textFieldIncomeAmountTextControllerValidator =
        _textFieldIncomeAmountTextControllerValidator;
    textFieldIncomeDateTextControllerValidator =
        _textFieldIncomeDateTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldIncomeAmountFocusNode?.dispose();
    textFieldIncomeAmountTextController?.dispose();

    textFieldIncomeDateFocusNode?.dispose();
    textFieldIncomeDateTextController?.dispose();
  }
}
