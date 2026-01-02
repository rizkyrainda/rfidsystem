import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_bundle/providers/accountinfo_provider.dart';
import 'package:ultimate_bundle/providers/appsettinginfo_provider.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/widgets/custom_elevated_button.dart';
import 'package:ultimate_bundle/generalapp/widgets/custom_text_form_field.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../controllers.dart';
import '../../helpers/colors.dart';
import '../../services/services.dart';
import '../../storages/realm.dart';

part 'screens/sign_in_screen.dart';
part 'widgets/build_background_image.dart';
part 'widgets/build_body.dart';
part 'widgets/build_username_textfield.dart';
part 'widgets/build_email_textfield.dart';
part 'widgets/build_header.dart';
part 'widgets/build_password_textfield.dart';
