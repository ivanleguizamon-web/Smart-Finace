import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_page_widget.dart' show LoginPageWidget;
import 'package:flutter/material.dart';

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldUser widget.
  FocusNode? textFieldUserFocusNode;
  TextEditingController? textFieldUserTextController;
  String? Function(BuildContext, String?)? textFieldUserTextControllerValidator;
  String? _textFieldUserTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 3) {
      return 'Requires at least 3 characters.';
    }
    if (val.length > 15) {
      return 'Maximum 15 characters allowed, currently ${val.length}.';
    }
    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Must start with a letter and can only contain letters, digits and - or _.';
    }
    return null;
  }

  // State field(s) for TextFIeldPassword widget.
  FocusNode? textFIeldPasswordFocusNode;
  TextEditingController? textFIeldPasswordTextController;
  late bool textFIeldPasswordVisibility;
  String? Function(BuildContext, String?)?
      textFIeldPasswordTextControllerValidator;
  String? _textFIeldPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Contraseña is required';
    }

    if (val.length < 6) {
      return 'Requires at least 6 characters.';
    }
    if (val.length > 20) {
      return 'Maximum 20 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // Stores action output result for [Validate Form] action in ButtonLogin widget.
  bool? validateFormLogin;
  // Stores action output result for [Backend Call - SQLite (LoginQuery)] action in ButtonLogin widget.
  List<LoginQueryRow>? queryLogin;

  @override
  void initState(BuildContext context) {
    textFieldUserTextControllerValidator =
        _textFieldUserTextControllerValidator;
    textFIeldPasswordVisibility = false;
    textFIeldPasswordTextControllerValidator =
        _textFIeldPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldUserFocusNode?.dispose();
    textFieldUserTextController?.dispose();

    textFIeldPasswordFocusNode?.dispose();
    textFIeldPasswordTextController?.dispose();
  }
}
