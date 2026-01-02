import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:lazy_load_listview/lazy_load_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:intl/intl.dart';
import 'package:lazy_load_listview/models/list_item.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'dart:ui' as ui;
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/widgets/custom_elevated_button.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
/*import 'package:stop_watch_timer/stop_watch_timer.dart';*/
import 'package:date_format/date_format.dart';
import 'package:collection/collection.dart';
import 'package:flutter_scroll_shadow/flutter_scroll_shadow.dart';
import 'package:tap_debouncer/tap_debouncer.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart' as overlay_loader;
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../controllers.dart';
import '../../services/services.dart';
import '../../storages/realm.dart';
import '../../widgets/debouncer.dart';

part 'screens/home_screen.dart';
part 'widgets/build_background_image.dart';
part 'widgets/build_body.dart';
part 'widgets/build_gradient.dart';
part 'widgets/build_top_left_menu.dart';
part 'widgets/build_top_right_menu.dart';
