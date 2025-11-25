import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'filter_widget.dart' show FilterWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class FilterModel extends FlutterFlowModel<FilterWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for DropDownIncomeCategory widget.
  List<String>? dropDownIncomeCategoryValue1;
  FormFieldController<List<String>>? dropDownIncomeCategoryValueController1;
  // State field(s) for DropDownExpenseCategory widget.
  List<String>? dropDownExpenseCategoryValue1;
  FormFieldController<List<String>>? dropDownExpenseCategoryValueController1;
  // State field(s) for DropDownIncomeCategory widget.
  List<String>? dropDownIncomeCategoryValue2;
  FormFieldController<List<String>>? dropDownIncomeCategoryValueController2;
  // State field(s) for DropDownExpenseCategory widget.
  List<String>? dropDownExpenseCategoryValue2;
  FormFieldController<List<String>>? dropDownExpenseCategoryValueController2;
  // State field(s) for TextFieldStart widget.
  FocusNode? textFieldStartFocusNode;
  TextEditingController? textFieldStartTextController;
  final textFieldStartMask = MaskTextInputFormatter(mask: '##/##/####');
  String? Function(BuildContext, String?)?
      textFieldStartTextControllerValidator;
  String? _textFieldStartTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '';
    }

    return null;
  }

  DateTime? datePicked1;
  // State field(s) for TextFieldEnd widget.
  FocusNode? textFieldEndFocusNode;
  TextEditingController? textFieldEndTextController;
  final textFieldEndMask = MaskTextInputFormatter(mask: '##/##/####');
  String? Function(BuildContext, String?)? textFieldEndTextControllerValidator;
  String? _textFieldEndTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '';
    }

    return null;
  }

  DateTime? datePicked2;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? validateForm;

  @override
  void initState(BuildContext context) {
    textFieldStartTextControllerValidator =
        _textFieldStartTextControllerValidator;
    textFieldEndTextControllerValidator = _textFieldEndTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldStartFocusNode?.dispose();
    textFieldStartTextController?.dispose();

    textFieldEndFocusNode?.dispose();
    textFieldEndTextController?.dispose();
  }
}
