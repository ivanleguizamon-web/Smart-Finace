import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'register_page_widget.dart' show RegisterPageWidget;
import 'package:flutter/material.dart';

class RegisterPageModel extends FlutterFlowModel<RegisterPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldUser widget.
  FocusNode? textFieldUserFocusNode;
  TextEditingController? textFieldUserTextController;
  String? Function(BuildContext, String?)? textFieldUserTextControllerValidator;
  String? _textFieldUserTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Llena todos los campos';
    }

    if (val.length < 3) {
      return 'El nombre de usuario debe tener al menos 3 caracteres.';
    }
    if (val.length > 15) {
      return 'EL nombre de usuario no debe tener más de 15 caracteres.';
    }
    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'El nombre usuario no es valido ';
    }
    return null;
  }

  // State field(s) for TextFieldPassword widget.
  FocusNode? textFieldPasswordFocusNode;
  TextEditingController? textFieldPasswordTextController;
  late bool textFieldPasswordVisibility;
  String? Function(BuildContext, String?)?
      textFieldPasswordTextControllerValidator;
  String? _textFieldPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Llena todos los campos';
    }

    if (val.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres.';
    }
    if (val.length > 20) {
      return 'La contraseña no debe tener más de 20 caracteres.';
    }

    return null;
  }

  // State field(s) for TextFieldConfirmPassword widget.
  FocusNode? textFieldConfirmPasswordFocusNode;
  TextEditingController? textFieldConfirmPasswordTextController;
  late bool textFieldConfirmPasswordVisibility;
  String? Function(BuildContext, String?)?
      textFieldConfirmPasswordTextControllerValidator;
  String? _textFieldConfirmPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Llena todos los campos';
    }

    if (val.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres.';
    }
    if (val.length > 20) {
      return 'La contraseña no debe tener más de 20 caracteres.';
    }

    return null;
  }

  // Stores action output result for [Validate Form] action in ButtonCreateAccount widget.
  bool? validateForm;
  // Stores action output result for [Backend Call - SQLite (ExistingUser)] action in ButtonCreateAccount widget.
  List<ExistingUserRow>? existingUser;

  @override
  void initState(BuildContext context) {
    textFieldUserTextControllerValidator =
        _textFieldUserTextControllerValidator;
    textFieldPasswordVisibility = false;
    textFieldPasswordTextControllerValidator =
        _textFieldPasswordTextControllerValidator;
    textFieldConfirmPasswordVisibility = false;
    textFieldConfirmPasswordTextControllerValidator =
        _textFieldConfirmPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldUserFocusNode?.dispose();
    textFieldUserTextController?.dispose();

    textFieldPasswordFocusNode?.dispose();
    textFieldPasswordTextController?.dispose();

    textFieldConfirmPasswordFocusNode?.dispose();
    textFieldConfirmPasswordTextController?.dispose();
  }
}
