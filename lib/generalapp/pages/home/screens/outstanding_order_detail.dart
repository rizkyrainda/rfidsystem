import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:intl/intl.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:ultimate_bundle/generalapp/controllers.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/services/services.dart';
import 'package:ultimate_bundle/generalapp/storages/realm.dart';

class OutstandingOrderDetail extends StatefulWidget {
  const OutstandingOrderDetail({Key? key}) : super(key: key);

  @override
  _OutstandingOrderDetailState createState() => _OutstandingOrderDetailState();
}

class _OutstandingOrderDetailState extends State<OutstandingOrderDetail> {
  var getArgs = Get.arguments;
  List<dynamic> dataOutstandingOrderHasInputReport = [];
  String? TagID;
  String? BarcodeID;
  var resultSubmit = null;
  final put_controller = Get.put(Controller());
  final Controller find_controller = Get.find();
  final _formKey = GlobalKey<FormBuilderState>();
  dynamic dataOutstandingOrderDetailAsync;
  bool isFirstInit = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> inputReportAsync(String order_no, String wdr, String quantity) async {
    final theme = Theme.of(context);
    var res = await Services.InputReport(find_controller.serverURLState, order_no, wdr, quantity);
    if (res["state"] == "Success") {
      setState(() {
        BarcodeID = res["cartlistid"];
        resultSubmit = res;
      });
      setState(() {
        dataOutstandingOrderHasInputReport.add(dataOutstandingOrderDetailAsync[0]["OrderNo"]);
      });
      Storage.saveBarcodeIds(res["cartlistid"]!);
      Navigator.pop(context);
    } else {
      find_controller.getPopupMessage(context, "INFO", res["message"],(){Navigator.pop(context);});
      //GFToast.showToast(res["message"], context);
    }
  }

  Future<void> inputReportForm(BuildContext context, dynamic dataOutstandingOrderDetailAsync) async {
    final theme = Theme.of(context);
    AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)!.account_information,
      body: Padding(
        padding: const EdgeInsets.only(
          top: 0.0,
          bottom: 10.0,
          left: 10.0,
          right: 10.0,
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(
                bottom: 10,
              ),
              child: Text(
                "${AppLocalizations.of(context)!.input_report}",
                style: theme.textTheme.headline1,
              ),
            ),
            Column(
              children: [
                FormBuilder(
                  key: _formKey,
                  child: Column(
                    children: [
                      FormBuilderRadioGroup(
                        decoration: InputDecoration(labelText: '${AppLocalizations.of(context)!.w_d_r}'),
                        name: 'wdr',
                        initialValue: '${AppLocalizations.of(context)!.good}',
                        validator: FormBuilderValidators.required(),
                        //good = * , repair = R , NG = NG
                        options: ['${AppLocalizations.of(context)!.good}', '${AppLocalizations.of(context)!.reject}', '${AppLocalizations.of(context)!.ng}'].map((wdr) => FormBuilderFieldOption(value: wdr)).toList(),
                      ),
                      FormBuilderTextField(
                        name: 'qty',
                        initialValue: "",
                        decoration: InputDecoration(
                          labelText: '${AppLocalizations.of(context)!.quantity}',
                        ),
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                        ]),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () async {
                          _formKey.currentState?.save();
                          if(_formKey.currentState!.validate()){
                            String f_wdr = _formKey.currentState!.fields['wdr']!.value;
                            String f_wdr_value = (f_wdr == "Good" ? "*" : (f_wdr == "Reject" ? "R" : (f_wdr == "NG" ? "NG" : "")));
                            String f_qty = _formKey.currentState!.fields['qty']!.value;
                            find_controller.execAsync(context, inputReportAsync(dataOutstandingOrderDetailAsync[0]["OrderNo"], f_wdr_value, f_qty), null);
                          }
                        },
                        style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                        icon: const FaIcon(
                          FontAwesomeIcons.floppyDisk,
                          size: 15,
                          color: Colors.white,
                        ),
                        label: Text(AppLocalizations.of(context)!.save),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      showCloseIcon: true,
    ).show();
  }

  Future<void> getTagID(BuildContext context) async {
    showMaterialModalBottomSheet(
      context: context,
      builder: (context) => SingleChildScrollView(
        controller: ModalScrollController.of(context),
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GFTypography(
                text: AppLocalizations.of(context)!.scan_tag_id,
                textColor: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle),
                dividerColor: (find_controller.isDarkModeState ? ColorDark.divider : ColorLight.divider),
              ),
              SizedBox(
                width: double.infinity,
                height: 250,
                child: MobileScanner(
                  allowDuplicates: false,
                  onDetect: (barcode, args) async {
                    if (barcode.rawValue == null) {
                      //debugPrint('Failed to scan Barcode');
                      find_controller.getPopupMessage(context, "INFO", "${AppLocalizations.of(context)!.failed}",(){Navigator.pop(context);});
                      /*
                      GFToast.showToast(
                        "${AppLocalizations.of(context)!.failed}",
                        context,
                      );
                      */
                    } else {
                      final String code = barcode.rawValue!;
                      setState(() {
                        TagID = code;
                      });
                      Navigator.pop(context);
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget? OutstandingDetailWidget(dynamic dataOutstandingOrderDetailAsync) {
    final theme = Theme.of(context);
    var checkIsInputReportSubmitted = dataOutstandingOrderHasInputReport.where((element) => element == getArgs[0]["OrderNo"]).length != 0;
    return Padding(
      padding: const EdgeInsets.only(
        top: 10.0,
        bottom: 10.0,
        left: 10.0,
        right: 10.0,
      ),
      child: Column(
        children: [
          Column(
            children: [
              SizedBox(
                height: 200,
                child: GridView.count(
                  crossAxisCount: 2,
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  childAspectRatio: 5,
                  children: <Widget>[
                    Text(("${AppLocalizations.of(context)!.order_no}"), style: TextStyle(fontSize: 14)),
                    Text(("${dataOutstandingOrderDetailAsync[0]["OrderNo"]}"), style: TextStyle(fontSize: 14)),
                    Text(("${AppLocalizations.of(context)!.part_no}"), style: TextStyle(fontSize: 14)),
                    Text(("${dataOutstandingOrderDetailAsync[0]["PartNo"]}"), style: TextStyle(fontSize: 14)),
                    Text(("${AppLocalizations.of(context)!.lot_size}"), style: TextStyle(fontSize: 14)),
                    Text(("${dataOutstandingOrderDetailAsync[0]["RevisedQtyDue"]}"), style: TextStyle(fontSize: 14)),
                    Text(("${AppLocalizations.of(context)!.need_date}"), style: TextStyle(fontSize: 14)),
                    Text(("${dataOutstandingOrderDetailAsync[0]["NeedDate"]}"), style: TextStyle(fontSize: 14)),
                    Text(("${AppLocalizations.of(context)!.status}"), style: TextStyle(fontSize: 14)),
                    Text(("${dataOutstandingOrderDetailAsync[0]["Objstate"]}"), style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              BarcodeID != "" ? Text(("${AppLocalizations.of(context)!.handling_unit}"), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)) : SizedBox.shrink(),
              BarcodeID != "" ? SizedBox(height: 10) : SizedBox.shrink(),
              GridView.count(
                crossAxisCount: 2,
                physics: BouncingScrollPhysics(),
                shrinkWrap: true,
                childAspectRatio: 5,
                children: <Widget>[
                  /*
                  Text(("${AppLocalizations.of(context)!.tag_id}"), style: TextStyle(fontSize: 14)),
                  Row(
                    children: [
                      TagID != ""
                          ? Text((TagID.toString()), style: TextStyle(fontSize: 14))
                          : IconButton(
                              icon: FaIcon(
                                FontAwesomeIcons.qrcode,
                                color: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle),
                              ),
                              padding: const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 0.0, right: 0.0),
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                getTagID(context);
                              },
                            ),
                    ],
                  ),
                  */
                  BarcodeID != "" ? Text(("${AppLocalizations.of(context)!.qr_barcode}"), style: TextStyle(fontSize: 14)) : SizedBox.shrink(),
                  BarcodeID != "" ? Text(("${BarcodeID}"), style: TextStyle(fontSize: 14)) : SizedBox.shrink(),
                  SizedBox(height: 10),
                ],
              ),
              checkIsInputReportSubmitted && BarcodeID != ""
                  ? Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () async {
                          var receive_date = DateFormat('MM/dd/yyyy hh:mm:ss a');
                          var receive_date_output = receive_date.format(new DateTime.now());
                          /*
                          Get.toNamed(
                            UIRoutes.pairing_form,
                            arguments: [
                              "${resultSubmit["cartlistid"]}",
                            ],
                          );
                          */
                          
                          Get.toNamed(
                            UIRoutes.outstanding_order_print,
                            arguments: [
                              "${resultSubmit["cust_part_no"]}~1100098~${resultSubmit["qty"]}~${resultSubmit["lotbatchno"]}", //QR ON TOP CENTER
                              "${dataOutstandingOrderDetailAsync[0]["OrderNo"]}", //ORDER NO
                              "${resultSubmit["cust_part_no"]}", //PART NO
                              "${resultSubmit["partdescription"]}", //PART DESC BAWAH
                              "${resultSubmit["qty"]}", //QTY
                              "1100098", // supplier code
                              "${resultSubmit["lotbatchno"]}", // lot batch no
                              "${resultSubmit["locationno"]}", // from loc
                              "${resultSubmit["shift"]}/${resultSubmit["line"]}", // shift/line
                              "${resultSubmit["lotsize"]}", // Lot Size
                              "${resultSubmit["receivedate"]}", //receive date
                              "${resultSubmit["cartlistid"]}", // barcode id
                              "${resultSubmit["partno"]} ${resultSubmit["lotbatchno"]}", //QR ON BOTTOM LEFT
                              "${find_controller.npkState}", //Sender
                              "${resultSubmit["cartlistid"]}", // QR ON BOTTOM RIGHT
                              "${resultSubmit["cust_uom"] == null ? resultSubmit["uom"] : resultSubmit["cust_uom"]}", //UOM
                              "${resultSubmit["partno"]}", //PART NO BAWAH
                            ],
                          );
                          
                          
                        },
                        style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                        icon: const FaIcon(
                          FontAwesomeIcons.print,
                          size: 15,
                          color: Colors.white,
                        ),
                        label: Text(AppLocalizations.of(context)!.print),
                      ), 
                      SizedBox(width: 10,),
                      find_controller.isBypassPairingInSODetailModeState ? ElevatedButton.icon(
                        onPressed: () async {
                          Get.toNamed(
                            UIRoutes.pairing_form,
                            arguments: [
                              "${resultSubmit["cartlistid"]}",
                            ],
                          );
                          
                        },
                        style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                        icon: const FaIcon(
                          FontAwesomeIcons.arrowRotateLeft,
                          size: 15,
                          color: Colors.white,
                        ),
                        label: Text("Pairing"),
                      ):SizedBox.shrink()
                    ],
                  )
                  : TagID.toString() == ""
                      ? ElevatedButton.icon(
                          onPressed: () async {
                            inputReportForm(context, dataOutstandingOrderDetailAsync);
                          },
                          style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                          icon: const FaIcon(
                            FontAwesomeIcons.pencil,
                            size: 15,
                            color: Colors.white,
                          ),
                          label: Text(AppLocalizations.of(context)!.input_report),
                        ) //SizedBox.shrink()
                      : ElevatedButton.icon(
                          onPressed: () async {
                            inputReportForm(context, dataOutstandingOrderDetailAsync);
                          },
                          style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                          icon: const FaIcon(
                            FontAwesomeIcons.pencil,
                            size: 15,
                            color: Colors.white,
                          ),
                          label: Text(AppLocalizations.of(context)!.input_report),
                        ),
            ],
          ),
        ],
      ),
    );
  }

  Future<dynamic> OutStandingOrderDetailAsync() async {
    setState(
      () {
        TagID = "";
        BarcodeID = "";
      },
    );
    var dataOutstandingOrderDetailApiAsync = await Services.OutstandingOrderDetail(
      find_controller.serverURLState,
      getArgs[0]["OrderNo"],
    );
    setState(() {
      dataOutstandingOrderDetailAsync = dataOutstandingOrderDetailApiAsync;
    });

    return dataOutstandingOrderDetailAsync;
  }

  Future<void> OutStandingOrderDetailView() async {
    find_controller.execAsync(context, OutStandingOrderDetailAsync(), null);
  }

  @override
  Widget build(BuildContext context) {
    if (!isFirstInit) {
      setState(() {
        isFirstInit = true;
      });
      OutStandingOrderDetailView();
    }

    return Scaffold(
      appBar: AppBar(title: Text("${AppLocalizations.of(context)!.outstanding_order_detail}")),
      body: dataOutstandingOrderDetailAsync != null
          ? SingleChildScrollView(
              child: OutstandingDetailWidget(dataOutstandingOrderDetailAsync),
            )
          : null,
    );
  }
}
