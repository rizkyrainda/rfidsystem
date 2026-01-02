part of '../home_page.dart';

class _BuildBody extends StatefulWidget {
  _BuildBody({
    Key? key,
    required this.scrollController,
    required this.reactionChanges,
  }) : super(key: key);
  var reactionChanges;
  final ScrollController scrollController;
  @override
  State<_BuildBody> createState() => _BuildBodyState();
}

class _BuildBodyState extends State<_BuildBody> {
  final searchFormController = TextEditingController();
  String sPartNo = "";
  final put_controller = Get.put(Controller());
  Controller find_controller = Get.find();
  List<dynamic> dataOutstandingOrder = [];
  String? SelectedDate;
  bool isLoaded = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      var now = new DateTime.now();
      var formatter = new DateFormat('yyyy-MM-dd');
      var formatterPickerDate = new DateFormat('yyyy-MM-dd');
      String formattedPickerDateString = formatterPickerDate.format(now);
      SelectedDate = formattedPickerDateString;
    });
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the widget tree.
    // This also removes the _printLatestValue listener.
    searchFormController.dispose();
    super.dispose();
  }

  Future<void> init() async {
    setState(() {
      isLoaded = true;
    });

    find_controller.execAsync(context, OutStandingOrderAsync(), null);
  }

  Future<void> OutStandingOrderByGetLocationAsync(String locationNo) async {
    List<dynamic> dataOutstandingOrderAsync = await Services.OutstandingOrder(find_controller.serverURLState, locationNo);
    if (dataOutstandingOrderAsync != null) {
      dataOutstandingOrderAsync.forEach((element) {
        setState(() {
          dataOutstandingOrder.add(element);
        });
      });
    }
  }

  Future<void> OutStandingOrderByLocationsAsync() async {
    for (var a = 0; a < find_controller.locationNoState.length; a++) {
      await OutStandingOrderByGetLocationAsync(find_controller.locationNoState[a]);
    }
  }

  Future<void> OutStandingOrderClear() async {
    dataOutstandingOrder.clear();
  }

  Future<void> OutStandingOrderAsync() async {
    Future.wait([
      OutStandingOrderClear(),
      OutStandingOrderByLocationsAsync(),
    ]);
  }

  Widget? OutStandingOrderListView() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 10,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 5,
                child: TextField(
                  onChanged: (e) {
                    setState(
                      () {
                        sPartNo = searchFormController.text;
                      },
                    );
                    widget.reactionChanges();
                  },
                  controller: searchFormController,
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      filled: true,
                      labelStyle: TextStyle(color: Colors.white70),
                      hintStyle: TextStyle(color: Colors.white70),
                      hintText: "Part No.",
                      fillColor: Colors.grey[800]),
                ),
              ),
              Expanded(
                flex: 1,
                child: IconButton(
                  icon: Icon(
                    Icons.calendar_month,
                  ),
                  iconSize: 50,
                  color: Colors.white,
                  splashColor: Colors.white,
                  onPressed: () {
                    showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(DateTime.now().year,DateTime.now().month, 1),
                      lastDate: DateTime(DateTime.now().year,DateTime.now().month, DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day),
                      cancelText: "",
                    ).then((pickedDate) {
                      setState(() {
                        var formatterPickerDate = new DateFormat('yyyy-MM-dd');
                        String formattedPickerDateString = formatterPickerDate.format(pickedDate!);
                        SelectedDate = formattedPickerDateString;
                      });
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        sPartNo != "" || SelectedDate !=null ? Padding(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
            bottom: 15,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Text("${AppLocalizations.of(context)!.filter_by} :", style: TextStyle(color: Colors.white),)
              ),
              Expanded(
                flex: 2,
                child: Text("${sPartNo != "" ? "Part No: "+sPartNo+"\n":""}${SelectedDate !=null ? "${AppLocalizations.of(context)!.selected_date}: "+SelectedDate!:""}", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ): SizedBox.shrink(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              ElevatedButton.icon(
                onPressed: () async {
                  await this.init();
                },
                style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                icon: const FaIcon(
                  FontAwesomeIcons.arrowRotateLeft,
                  size: 15,
                  color: Colors.white,
                ),
                label: Text(AppLocalizations.of(context)!.refresh),
              ),
              SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () async {
                  setState(() {
                    var now = new DateTime.now();
                    var formatter = new DateFormat('yyyy-MM-dd');
                    var formatterPickerDate = new DateFormat('yyyy-MM-dd');
                    String formattedPickerDateString = formatterPickerDate.format(now);
                    SelectedDate = formattedPickerDateString;
                    sPartNo = "";
                    searchFormController.text = sPartNo;
                  },);
                },
                style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                icon: const FaIcon(
                  FontAwesomeIcons.eraser,
                  size: 30,
                  color: Colors.white,
                ),
                label: const SizedBox.shrink(),
              ),
              SizedBox(width: 10),
              Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(AppLocalizations.of(context)!.step_1, style: const TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold)),
                Text(
                  AppLocalizations.of(context)!.step_1_desc,
                  style: const TextStyle(color: Colors.white, fontSize: 11.0, fontWeight: FontWeight.bold),
                ),
              ]),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                for (var index = 0; index < dataOutstandingOrder.length; index++) ...[
                  (sPartNo == "" && (DateTime.parse(SelectedDate!).isAfter(DateTime.parse(dataOutstandingOrder[index]["NeedDate"].toString())) || SelectedDate == dataOutstandingOrder[index]["NeedDate"].toString()) && dataOutstandingOrder[index]["Objstate"].toString().toLowerCase() != "closed")
                      ? GFCard(
                          content: ListTile(
                            onTap: () {
                              //OutStandingOrderDetailView(dataOutstandingOrder[index]);
                              Get.toNamed<dynamic>(UIRoutes.outstanding_order_detail, arguments: [dataOutstandingOrder[index]]);
                            },
                            title: Text("${AppLocalizations.of(context)!.order_no}: ${dataOutstandingOrder[index]["OrderNo"]}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle))),
                            subtitle: Text("\n${AppLocalizations.of(context)!.part_no}: ${dataOutstandingOrder[index]["PartNo"]}\n" + "${AppLocalizations.of(context)!.need_date}: ${dataOutstandingOrder[index]["NeedDate"]}", style: TextStyle(color: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle))),
                          ),
                        )
                      : (dataOutstandingOrder[index]["PartNo"].toString().toLowerCase().contains(sPartNo.toLowerCase()) && (DateTime.parse(SelectedDate!).isAfter(DateTime.parse(dataOutstandingOrder[index]["NeedDate"].toString())) || SelectedDate == dataOutstandingOrder[index]["NeedDate"].toString()) && dataOutstandingOrder[index]["Objstate"].toString().toLowerCase() != "closed")
                          ? GFCard(
                              content: ListTile(
                                onTap: () {
                                  //OutStandingOrderDetailView(dataOutstandingOrder[index]);
                                  Get.toNamed<dynamic>(UIRoutes.outstanding_order_detail, arguments: [dataOutstandingOrder[index]]);
                                },
                                title: Text("${AppLocalizations.of(context)!.order_no}: ${dataOutstandingOrder[index]["OrderNo"]}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle))),
                                subtitle: Text("\n${AppLocalizations.of(context)!.part_no}: ${dataOutstandingOrder[index]["PartNo"]}\n" + "${AppLocalizations.of(context)!.need_date}: ${dataOutstandingOrder[index]["NeedDate"]}", style: TextStyle(color: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle))),
                              ),
                            )
                          : SizedBox.shrink()
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final _formSKey = GlobalKey<FormBuilderState>();
    Locale currentLocale = Localizations.localeOf(context);
    (isLoaded ? null : this.init());
    return OutStandingOrderListView()!;
  }
}
