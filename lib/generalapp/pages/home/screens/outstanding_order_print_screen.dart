import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';
import 'package:barcode/barcode.dart' as bc;

import 'package:esc_pos_utils/esc_pos_utils.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
//import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:ultimate_bundle/generalapp/controllers.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/pages/home/widgets/blue_print.dart';
import 'package:image/image.dart' as ImageProcess;
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:zbr/zbr.dart';

//FlutterBlue flutterBlue = FlutterBlue.instance;

class OutstandingOrderPrintScreen extends StatefulWidget {
  const OutstandingOrderPrintScreen({Key? key}) : super(key: key);

  @override
  _OutstandingOrderPrintScreenState createState() => _OutstandingOrderPrintScreenState();
}

class _OutstandingOrderPrintScreenState extends State<OutstandingOrderPrintScreen> {
  final _zbrPlugin = Zbr();

  //List<ScanResult>? scanResult;
  double widthSizePrintSpace=573;
  bool isPrintExecuted = false;
  Uint8List? imageInMemoryToPrint;
  RenderRepaintBoundary? boundaryImageInMemoryToPrint;
  GlobalKey _globalKeyImageInMemoryToPrint = new GlobalKey();

  dynamic vARG = Get.arguments;
  String? vQRTOPCENTER;
  String? vORDERNO;
  String? vPARTNO;
  String? vPARTDESC;
  String? vQTY;
  String? vSUPPLIERCODE;
  String? vLOTBATCHNO;
  String? vFROMLOC;
  String? vSHIFTLINE;
  String? vLOTSIZE;
  String? vRECEIVEDATE;
  String? vBARCODEID;
  String? vQRBOTTOMLEFT;
  String? vSENDER;
  String? vQRBOTTOMRIGHT;
  String? vUOM;
  String? vPARTNOBAWAH;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance?.addPostFrameCallback((_) async {
      boundaryImageInMemoryToPrint = _globalKeyImageInMemoryToPrint.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      Future.delayed(Duration(seconds: 5), () async {
        final Controller find_controller = Get.find();
        await processingTemplate();
        await printWithZebraDevice(find_controller.printerMACAddrState);
        Future.delayed(Duration(seconds: 10), () async {
          Get.toNamed(UIRoutes.pairing_form, arguments: [vARG[11]]);
        });
      });
    });
    setState(() {
      vQRTOPCENTER = vARG[0];
      vORDERNO = vARG[1];
      vPARTNO = vARG[2];
      vPARTDESC = vARG[3];
      vQTY = vARG[4];
      vSUPPLIERCODE = vARG[5];
      vLOTBATCHNO = vARG[6];
      vFROMLOC = vARG[7];
      vSHIFTLINE = vARG[8];
      vLOTSIZE = vARG[9];
      vRECEIVEDATE = vARG[10];
      vBARCODEID = vARG[11];
      vQRBOTTOMLEFT = vARG[12];
      vSENDER = vARG[13];
      vQRBOTTOMRIGHT = vARG[14];
      vUOM = vARG[15];
      vPARTNOBAWAH = vARG[16];
    });
    //findDevices();
  }

  void findDevices() {
    //flutterBlue.startScan(timeout: const Duration(seconds: 4));
    //flutterBlue.scanResults.listen((results) {
    setState(() {
      //scanResult = results;
    });
    //});
    //flutterBlue.stopScan();
  }

  Future<void> processingTemplate() async {
    try {
      if (boundaryImageInMemoryToPrint != null) {
        ui.Image image = await boundaryImageInMemoryToPrint!.toImage();
        ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        Uint8List pngBytes = byteData!.buffer.asUint8List();
        setState(() {
          imageInMemoryToPrint = pngBytes;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  /*
  Future<void> printWithDevice(BluetoothDevice device) async {
    await device.connect();
    final gen = Generator(PaperSize.mm58, await CapabilityProfile.load());
    final printer = BluePrint();
    Uint8List imgFile = imageInMemoryToPrint!;
    final img = ImageProcess.decodeImage(imgFile);
    printer.add(gen.image(img as ImageProcess.Image));
    await printer.printData(device);
    await device.disconnect();
    //Get.toNamed(UIRoutes.pairing_form);
  }
  */
  Future<void> printWithZebraDevice(String MacAddr) async {
    try{
    final Controller find_controller = Get.find();
    Uint8List imgFile = imageInMemoryToPrint!;
    final tempDir = await getExternalStorageDirectory();
    int dateNowTimeStamp = DateTime.now().millisecondsSinceEpoch;
    var imgPathString = '${tempDir!.path}/${dateNowTimeStamp.toString()}_so_print.jpg';
    final file = await new File(imgPathString).create();
    file.writeAsBytesSync(imgFile);
    await _zbrPlugin.getStarted(MacAddr, imgPathString);
    }catch(e){
      var a=e;
      var s="";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${AppLocalizations.of(context)!.printing}')),
      body: Stack(
        fit: StackFit.loose,
        children: [
          Positioned(
            width: widthSizePrintSpace,
            child: RepaintBoundary(
              key: _globalKeyImageInMemoryToPrint,
              child: SizedBox(
                width: widthSizePrintSpace,
                child: DecoratedBox(
                  decoration: const BoxDecoration(color: Colors.white),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 70,
                      ),
                      vPARTNO != "null"
                          ? Table(
                              border: TableBorder.all(width: 5),
                              columnWidths: {
                                0: FlexColumnWidth(1),
                              },
                              children: [
                                TableRow(children: [
                                  Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Column(
                                      children: [
                                        //Divider(color: Colors.black),
                                        Text(
                                          "PART INFORMATION",
                                          style: TextStyle(
                                            fontSize: 25,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        QrImage(
                                          data: "${vQRTOPCENTER}",
                                          version: QrVersions.auto,
                                          size: 170.0,
                                        ),
                                        Table(
                                          border: null,
                                          children: [
                                            TableRow(children: [
                                              Text(
                                                'Part No',
                                                style: TextStyle(color: Colors.black, fontSize: 18),
                                              ),
                                              Text(
                                                'Qty',
                                                style: TextStyle(color: Colors.black, fontSize: 18),
                                              ),
                                            ]),
                                            TableRow(children: [
                                              Text(
                                                '${vPARTNO}',
                                                style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
                                              ),
                                              Text(
                                                '${vQTY} ${vUOM}',
                                                style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
                                              ),
                                            ]),
                                            TableRow(children: [
                                              Text(
                                                'Supplier Code',
                                                style: TextStyle(color: Colors.black, fontSize: 18),
                                              ),
                                              Text(
                                                'Lot/Batch No',
                                                style: TextStyle(color: Colors.black, fontSize: 18),
                                              ),
                                            ]),
                                            TableRow(children: [
                                              Text(
                                                '${vSUPPLIERCODE}',
                                                style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
                                              ),
                                              Text(
                                                '${vLOTBATCHNO}',
                                                style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
                                              ),
                                            ]),
                                          ],
                                        ),
                                        //Divider(color: Colors.black),
                                        SizedBox(height: 10),
                                      ],
                                    ),
                                  ),
                                  
                                ]),
                              ],
                            )
                          : SizedBox.shrink(),
                      //Divider(color: Colors.black),
                      SizedBox(height: 10),
                      Table(
                        border: TableBorder(top: BorderSide(width: 5),left: BorderSide(width: 5),right: BorderSide(width: 5),),
                        columnWidths: {
                          0: FlexColumnWidth(9),
                          1: FlexColumnWidth(3),
                        },
                        children: [
                          TableRow(children: [
                            Padding(
                              padding: EdgeInsets.only(top: 10, left: 10, bottom:10),
                              child: SizedBox(
                                child: Table(
                                  columnWidths: {
                                    0: FlexColumnWidth(1.3),
                                    1: FlexColumnWidth(1.3),
                                    2: FlexColumnWidth(1.4),
                                    3: FlexColumnWidth(2),
                                    4: FlexColumnWidth(2),
                                    5: FlexColumnWidth(3),
                                  },
                                  children: [
                                    TableRow(children: [
                                      Text(
                                        'From\nLoc',
                                        style: TextStyle(color: Colors.black, fontSize: 15),
                                      ),
                                      Text(
                                        'Shift/\nLine',
                                        style: TextStyle(color: Colors.black, fontSize: 15),
                                      ),
                                      Text(
                                        'SO Lot\nSize',
                                        style: TextStyle(color: Colors.black, fontSize: 15),
                                      ),
                                      Text(
                                        'Lot/Batch\nNo',
                                        style: TextStyle(color: Colors.black, fontSize: 15),
                                      ),
                                      Text(
                                        'Receive\nDate',
                                        style: TextStyle(color: Colors.black, fontSize: 15),
                                      ),
                                    ]),
                                    TableRow(children: [
                                      Text(
                                        '${vFROMLOC}',
                                        style: TextStyle(color: Colors.black, fontSize: 13),
                                      ),
                                      Text(
                                        '${vSHIFTLINE}',
                                        style: TextStyle(color: Colors.black, fontSize: 13),
                                      ),
                                      Text(
                                        '${vLOTSIZE}',
                                        style: TextStyle(color: Colors.black, fontSize: 13),
                                      ),
                                      Text(
                                        '${vLOTBATCHNO}',
                                        style: TextStyle(color: Colors.black, fontSize: 13),
                                      ),
                                      Text(
                                        '${vRECEIVEDATE}',
                                        style: TextStyle(color: Colors.black, fontSize: 13, overflow: TextOverflow.fade),
                                      ),
                                    ]),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 10, right: 10, bottom:10),
                              child: SizedBox(
                                child: Table(
                                  columnWidths: {
                                    0: FlexColumnWidth(12),
                                  },
                                  children: [
                                    TableRow(children: [
                                      Text(
                                        'Barcode\nTransport',
                                        textAlign: TextAlign.end,
                                        style: TextStyle(color: Colors.black, fontSize: 20),
                                      ),
                                    ]),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                        ],
                      ),
                      //Divider(color: Colors.black),
                      Table(
                        border: TableBorder(top: BorderSide(width: 5),left: BorderSide(width: 5),right: BorderSide(width: 5),),
                        columnWidths: {
                          0: FlexColumnWidth(1),
                        },
                        children: [
                          TableRow(children: [
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Table(
                                    columnWidths: {
                                      0: FlexColumnWidth(8),
                                      1: FlexColumnWidth(4),
                                    },
                                    children: [
                                      TableRow(children: [
                                        Column(children: [
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              'Part No',
                                              textAlign: TextAlign.left,
                                              style: TextStyle(color: Colors.black, fontSize: 18),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              '${vPARTNOBAWAH}',
                                              textAlign: TextAlign.left,
                                              style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              'Part Description',
                                              textAlign: TextAlign.left,
                                              style: TextStyle(color: Colors.black, fontSize: 18),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              '${vPARTDESC}',
                                              textAlign: TextAlign.left,
                                              style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ]),
                                        Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.bottomLeft,
                                              child: 
                                              /*
                                              BarcodeWidget(
                                                barcode: bc.Barcode.code128(),
                                                data: '${vQRBOTTOMRIGHT}',
                                                height: 100.0
                                              )*/
                                              QrImage(
                                                data: "${vQRBOTTOMRIGHT}",
                                                version: QrVersions.auto,
                                                size: 100.0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ]),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Table(
                                    columnWidths: {
                                      0: FlexColumnWidth(12),
                                    },
                                    children: [
                                      TableRow(children: [
                                        Column(
                                          children: [
                                            Row(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(left: 10),
                                                  child: SizedBox(
                                                    height: 80,
                                                    child: Align(
                                                      alignment: Alignment.topLeft,
                                                      child: QrImage(
                                                        padding: EdgeInsets.zero,
                                                        data: "${vQRBOTTOMLEFT}",
                                                        version: QrVersions.auto,
                                                        size: 70.0,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(left: 10, right: 10),
                                                  child: SizedBox(
                                                    height: 80,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Align(
                                                          alignment: Alignment.topLeft,
                                                          child: Text(
                                                            'Qty',
                                                            textAlign: TextAlign.left,
                                                            style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                                                          ),
                                                        ),
                                                        Container(
                                                          padding: EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                            color: Colors.black,
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${vQTY}',
                                                              style: TextStyle(
                                                                fontSize: 18,
                                                                color: Colors.white,
                                                              ),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(left: 10, right: 10),
                                                  child: SizedBox(
                                                    height: 80,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Align(
                                                          alignment: Alignment.topLeft,
                                                          child: Text(
                                                            'PERHATIAN :',
                                                            textAlign: TextAlign.left,
                                                            style: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment: Alignment.topLeft,
                                                          child: Text(
                                                            'Stock Barang harus memiliki barcode.\nPerpindahan barang harus scan barcode.\nTandai\/centang barcode setelah discan.',
                                                            textAlign: TextAlign.left,
                                                            style: TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ]),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ]),
                        ],
                      ),
                      Table(
                        border: TableBorder.all(width: 5),
                        columnWidths: {
                          0: FlexColumnWidth(4),
                          0: FlexColumnWidth(2),
                          0: FlexColumnWidth(2),
                          0: FlexColumnWidth(2),
                        },
                        children: [
                          TableRow(children: [
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Barcode Id',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(color: Colors.black, fontSize: 15),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(top: 10, bottom: 10),
                                    child: Text(
                                      '${vBARCODEID}',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(color: Colors.black, fontSize: 14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'QA',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.black, fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Sender',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.black, fontSize: 15),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(top: 10, bottom: 10),
                                    child: Text(
                                      '${vSENDER}',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.black, fontSize: 14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Receiver',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.black, fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ]),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          DecoratedBox(
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Center(
              child: RichText(
                text: TextSpan(
                  children: [
                    WidgetSpan(
                      child: Icon(Icons.print, size: 200, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
