import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_bundle/l10n/generalapp_languages/l10n.dart';
import 'package:ultimate_bundle/providers/appsettinginfo_provider.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/services/services.dart';
import 'package:ultimate_bundle/generalapp/widgets/custom_app_bar.dart';
import 'package:ultimate_bundle/providers/locale_provider.dart';
import 'package:ultimate_bundle/providers/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:getwidget/getwidget.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/models.dart';
import 'package:ultimate_bundle/generalapp/storages/realm.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart' as overlay_loader;
import 'package:uhf_gcfh907/uhf_gcfh907.dart';

import '../../controllers.dart';

part 'screens/settings.dart';
