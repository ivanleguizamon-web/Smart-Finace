import '/components_new_registration/component_expenses/component_expenses_widget.dart';
import '/components_new_registration/component_goals/component_goals_widget.dart';
import '/components_new_registration/component_income/component_income_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'new_registration_widget.dart' show NewRegistrationWidget;
import 'package:flutter/material.dart';

class NewRegistrationModel extends FlutterFlowModel<NewRegistrationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Model for ComponentIncome component.
  late ComponentIncomeModel componentIncomeModel;
  // Model for ComponentExpenses component.
  late ComponentExpensesModel componentExpensesModel;
  // Model for ComponentGoals component.
  late ComponentGoalsModel componentGoalsModel;

  @override
  void initState(BuildContext context) {
    componentIncomeModel = createModel(context, () => ComponentIncomeModel());
    componentExpensesModel =
        createModel(context, () => ComponentExpensesModel());
    componentGoalsModel = createModel(context, () => ComponentGoalsModel());
  }

  @override
  void dispose() {
    componentIncomeModel.dispose();
    componentExpensesModel.dispose();
    componentGoalsModel.dispose();
  }
}
