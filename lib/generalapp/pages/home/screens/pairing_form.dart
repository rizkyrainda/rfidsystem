import 'dart:async';
import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/services/services.dart';

import 'package:flutter/services.dart';
import 'package:uhf_gcfh907/uhf_gcfh907.dart';
import 'package:ultimate_bundle/generalapp/storages/realm.dart';

class PairingForm extends StatefulWidget {
  const PairingForm({Key? key}) : super(key: key);

  @override
  _PairingFormState createState() => _PairingFormState();
}

class _PairingFormState extends State<PairingForm> {
  final _uhfGcfh907Plugin = UhfGcfh907();
  dynamic vARG = Get.arguments;
  TextEditingController idSarSearch = TextEditingController();
  TextEditingController bIds= TextEditingController();
  TextEditingController sBarCIds= TextEditingController();
  List<dynamic>? barcodeIdsListForPairing=[];
  String barcodeIdInputManual="";
  List<dynamic> dataTags = [];
  String dataTagsLength = "0";
  final List<String> dataTagsSelectedList = [];
  int counter = 0;
  Future<void> cleanAndDeleteBarcodeId(BuildContext context, bool isClean, int index) async {
    final theme = Theme.of(context);
    if(isClean){
      AwesomeDialog(
        context: context,
        autoDismiss: false,
        onDismissCallback: (type) async {},
        dialogType: DialogType.warning,
        headerAnimationLoop: false,
        animType: AnimType.bottomSlide,
        title: AppLocalizations.of(context)!.clear_title,
        titleTextStyle: theme.textTheme.headline1,
        desc: AppLocalizations.of(context)!.clear_title_desc,
        showCloseIcon: false,
        btnCancelText: AppLocalizations.of(context)!.cancel,
        btnCancelOnPress: () async {
          Navigator.pop(context);
        },
        btnOkText: AppLocalizations.of(context)!.ok,
        btnOkOnPress: () async {
          Storage.destroyBarcodeIds();
          setState(() {
            barcodeIdsListForPairing=Storage.getBarcodeIds() !=null ? Storage.getBarcodeIds()!.toList():[];
            bIds.text="";
            barcodeIdInputManual="";
          });
          Navigator.pop(context);
        },
      ).show();
    }else{
      var checkIfExist=Storage.checkBarcodeIdsByBIds(bIds.text, barcodeIdsListForPairing![index].barcode_id);
      if(checkIfExist){
        setState(() {
          bIds.text="";
          barcodeIdInputManual="";
        });
      }
      Storage.removeBarcodeIds(index);
      setState(() {
        barcodeIdsListForPairing=Storage.getBarcodeIds() !=null ? Storage.getBarcodeIds()!.toList():[];
      });
    }
  }
  Future<void> rescan() async {
    setState(() {
      barcodeIdsListForPairing=Storage.getBarcodeIds() !=null ? Storage.getBarcodeIds()!.toList():[];
    });
    var dataTagsFromRFIDReader = await _uhfGcfh907Plugin.getRFIDList();
    setState(() {
      dataTags = dataTagsFromRFIDReader;
      dataTagsLength = dataTags.length.toString();
    });
  }

  @override
  void initState() {
    super.initState();
    rescan();
    //pairingBarcodeAsync();
  }

  Future<void> pairingBarcodeAsync(String BarcodeId, String SaranaID) async {
    var barcodeIdValue=BarcodeId == "?????" ? barcodeIdInputManual : BarcodeId;
    var asyncData = await Services.Pairing(
      find_controller.serverURLState,
      barcodeIdValue,
      SaranaID,
    );
    if(asyncData["success"]==true){
      find_controller.getPopupMessage(context, "INFO", "[${SaranaID}] ${asyncData["message"]}",(){
        if(counter == 1){
          Get.toNamed(UIRoutes.home);
        }else{
          //Navigator.pop(context);
          setState((){
            counter = counter-1;
          });
        }
      });
    }else{
      find_controller.getPopupMessage(context, "INFO", "[${SaranaID}] ${asyncData["message"]}",(){
      });
    }
    /*
    var asyncData = await Services.Pairing(
      find_controller.serverURLState,
      "306931-2",
      "21ALLC-100-0395",
    );
    */
    var a = "";
  }

  Future<dynamic> countCounter(countersTemp) async {
    for (var x = 0; x < dataTagsSelectedList.length; x++) {
      if(dataTagsSelectedList[x].toString().contains(idSarSearch.text.toUpperCase())){
        setState((){
          counter = countersTemp++;
        });
      }
    }
  }

  Future<dynamic> pairs() async {
    var countersTemp=1;
    await countCounter(countersTemp);
    for (var x = 0; x < dataTagsSelectedList.length; x++) {
      if(dataTagsSelectedList[x].toString().contains(idSarSearch.text.toUpperCase())){
        setState((){
          counter = countersTemp++;
        });
        //debugPrint(dataTagsSelectedList[x].toString().replaceAll(' ', ''));
        await pairingBarcodeAsync(vARG[0], dataTagsSelectedList[x].toString().replaceAll(' ', ''));
      }
    }
    /*
    for (var x = 0; x < dataTags.length; x++) {
      await pairingBarcodeAsync(vARG[0], dataTags[x].toString().replaceAll(' ', ''));
    }
    */
    /*
    GFToast.showToast(
      "Success Pairing",
      context,
    );
    */
  }

  Future<void> resetFormSearch() async {
    await EasyLoading.show(status: AppLocalizations.of(context)!.loading);
    idSarSearch.text="";
    await EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      appBar: AppBar(title:  Text('${AppLocalizations.of(context)!.pairing_form}')),
      body: Padding(padding: EdgeInsets.all(10), child: Column(
        children: [
          Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text("Barcode ID", style: TextStyle(fontSize: 18)),
              ),
              vARG[0] != "?????" ? Align(
                alignment: Alignment.topLeft,
                child: Text(vARG[0], style: TextStyle(fontSize: 18)),
              ): Row(
                  children: [
                    Expanded(flex: 1, child: TextField(
                      controller: bIds,
                      onChanged: (text) {
                        setState(() {
                          barcodeIdInputManual=text;
                        });
                      },
                    ),),
                    SizedBox(
                      height: 20,
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        showMaterialModalBottomSheet(
                          enableDrag: false,
                          context: context,
                          builder: (context) => SizedBox(
                            height: 600,
                            child: Column(
                              children: [
                                Expanded(flex: 1,child: Align(
                                  alignment: Alignment.center,
                                  child: Text("${AppLocalizations.of(context)!.select_barcode_id}", style: TextStyle(fontSize: 18)),
                                ),),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 18,),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 5,
                                          child: TextField(
                                            decoration: InputDecoration(
                                              hintText: '${AppLocalizations.of(context)!.search}'
                                            ),
                                            controller: sBarCIds,
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.cleaning_services, color: Colors.red),
                                          onPressed: () {
                                            cleanAndDeleteBarcodeId(context,true,0);
                                          }
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 6,
                                  child: ListView.builder(
                                    itemCount: barcodeIdsListForPairing! != null ? barcodeIdsListForPairing!.where((element) => element.barcode_id.contains(sBarCIds.text)).toList().length:0,
                                    itemBuilder: (context, i) {
                                      return ListTile(
                                        title: Text(barcodeIdsListForPairing!.where((element) => element.barcode_id.contains(sBarCIds.text)).toList()[i].barcode_id.toString()),
                                        trailing: IconButton(
                                          icon: const Icon(Icons.delete),
                                          onPressed: () {
                                            cleanAndDeleteBarcodeId(context,false, i);
                                          }
                                        ),
                                        onTap: () {
                                          setState(() {
                                            bIds.text=barcodeIdsListForPairing!.where((element) => element.barcode_id.contains(sBarCIds.text)).toList()[i].barcode_id.toString();
                                            barcodeIdInputManual=barcodeIdsListForPairing!.where((element) => element.barcode_id.contains(sBarCIds.text)).toList()[i].barcode_id.toString();
                                          });
                                          Navigator.pop(context);
                                        },
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],),
          ],),
          Column(children: [
            Align(
              alignment: Alignment.topLeft,
              child: Text("${AppLocalizations.of(context)!.amount} Sarana", style: TextStyle(fontSize: 18)),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Text(dataTagsLength, style: TextStyle(fontSize: 18)),
            ),
          ],),
          //input search
          Padding(padding: EdgeInsets.only(bottom: 10), child: TextField(
            controller: idSarSearch,
            decoration: InputDecoration(
              hintText: 'Search ID Sarana'
            ),
            onChanged: (value) async {
              setState(() {
                dataTags = dataTags.toList();
                dataTagsLength = dataTags.where((element) => element.contains(value.toUpperCase())).toList().length.toString();
              });
            },
          ),),
          dataTags.length != 0
            ? Expanded(flex: 5, child: Column(
              children: [
                Expanded(flex:1, child: ListView.builder(
                itemCount: dataTags.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Visibility(visible: dataTags[index].contains(idSarSearch.text.toUpperCase()), child: Row(
                      children: [
                        Checkbox(
                          value: dataTagsSelectedList.any((element) => element == dataTags[index]),
                          onChanged: (value) {
                            setState(() {
                              dataTags = dataTags.toList();
                              dataTagsLength = dataTags.where((element) => element.contains(idSarSearch.text.toUpperCase())).length.toString();
                              dataTagsSelectedList.contains(dataTags[index]) ? dataTagsSelectedList.removeWhere((item) => item == dataTags[index]) : dataTagsSelectedList.add(dataTags[index]);
                              //idSarSearch.text = "";
                            });
                          }
                        ),
                        Text("> ${dataTags[index]}", style: TextStyle(fontSize: 18)),
                        Spacer(),
                        SizedBox.fromSize(
                          size: Size(30, 30), // button width and height
                          child: ClipOval(
                            child: Material(
                              color: Colors.red, // button color
                              child: InkWell(
                                splashColor: Colors.green, // splash color
                                onTap: () {
                                  setState(() {
                                    dataTagsSelectedList.removeWhere((item) => item == dataTags[index]);
                                    dataTags.removeAt(index);
                                    dataTagsLength = dataTags.where((element) => element.contains(idSarSearch.text.toUpperCase())).length.toString();
                                    //idSarSearch.text = "";
                                  },);
                                }, // button pressed
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Icon(Icons.delete), // icon
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),),
                  );
                })),
              ],
            ))
            : Text("-", style: TextStyle(fontSize: 18)),
          Column(children: [
            Row(
              children: [
                dataTags.length != 0 ? ElevatedButton(
                  onPressed: () async {
                    //await resetFormSearch();
                    await find_controller.execAsync(context, pairs(), null);
                    /*
                    Future.delayed(const Duration(seconds: 2), () {
                      Get.toNamed(UIRoutes.home);
                    });
                    */
                  },
                  child: Text("${AppLocalizations.of(context)!.submit}")
                ): ElevatedButton(
                  onPressed: null,
                  child: Text("${AppLocalizations.of(context)!.submit}")
                ),
                const SizedBox(
                  width: 10,
                ),
                ElevatedButton(
                    onPressed: () async {
                      await rescan();
                    },
                    child: Text("${AppLocalizations.of(context)!.rescan_rfid}")),
              ],
            )
          ],)
        ],
      ),),
    );
  }
}
