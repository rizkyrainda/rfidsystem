import 'dart:convert';

import 'package:get/get.dart';
import 'package:ultimate_bundle/generalapp/controllers.dart';
import 'package:ultimate_bundle/generalapp/models.dart';

import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

class Services {
  static Controller find_controller = Get.find();
  static Future<dynamic> Login(
    String service_url,
    String user,
    String password,
  ) async {
    var client = http.Client();
    var url = Uri.parse(service_url + '/barcode/api/login');
    var jsonResponse;
    try {
      Map dataForm = {
        'Username': user,
        'Password': password,
      };
      var bodyForm = json.encode(dataForm);
      var response = await client.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: bodyForm,
      );
      if (response.statusCode != 200 && response.statusCode != 401) {
        return null;
      }
      jsonResponse = convert.jsonDecode(response.body);
    } catch (error) {
      jsonResponse = null;
    }
    return jsonResponse;
  }

  static Future<dynamic> OutstandingOrder(
    String service_url,
    String location,
  ) async {
    var client = http.Client();
    var url = Uri.parse(service_url + '/portal/api/shoporderreceivelist');
    var jsonResponse;
    try {
      Map dataForm = {
        'locationno': location,
      };
      var headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${find_controller.apiKeyState}',
      };
      var bodyForm = json.encode(dataForm);
      var response = await client.post(
        url,
        headers: headers,
        body: bodyForm,
      );
      if (response.statusCode != 200) {
        return null;
      }
      jsonResponse = convert.jsonDecode(response.body);
    } catch (error) {
      jsonResponse = null;
    }
    return jsonResponse;
  }

  static Future<dynamic> OutstandingOrderDetail(
    String service_url,
    String order_no,
  ) async {
    var client = http.Client();
    var url = Uri.parse(service_url + '/portal/api/shoporderdetail');
    var jsonResponse;
    try {
      Map dataForm = {
        'orderno': order_no,
      };
      var bodyForm = json.encode(dataForm);
      var response = await client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${find_controller.apiKeyState}',
        },
        body: bodyForm,
      );
      if (response.statusCode != 200) {
        return null;
      }
      jsonResponse = convert.jsonDecode(response.body);
    } catch (error) {
      jsonResponse = null;
    }
    return jsonResponse;
  }

  static Future<dynamic> InputReport(
    String service_url,
    String order_no,
    String wdr,
    String quantity,
  ) async {
    var client = http.Client();
    var url = Uri.parse(service_url + '/portal/api/shopordersubmit');
    var jsonResponse;
    try {
      Map dataForm = {
        'orderno': order_no,
        'qtyso': quantity,
        'wdr': wdr,
        'uid': find_controller.usernameState,
        'npk': find_controller.npkState,
      };
      var bodyForm = json.encode(dataForm);
      var response = await client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${find_controller.apiKeyState}',
        },
        body: bodyForm,
      );
      if (response.statusCode != 200) {
        return null;
      }
      jsonResponse = convert.jsonDecode(response.body);
    } catch (error) {
      jsonResponse = null;
    }
    return jsonResponse;
  }

  static Future<dynamic> Pairing(
    String service_url,
    String barcode_id,
    String handling_unit_id,
  ) async {
    var client = http.Client();
    var url = Uri.parse(service_url + '/barcode/api/mappingbarcodehandling');
    var jsonResponse;
    try {
      Map dataForm = {
        'barcodeId': barcode_id,
        'handlingUnitType': handling_unit_id,
      };
      var bodyForm = json.encode(dataForm);
      var response = await client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${find_controller.apiKeyState}',
        },
        body: bodyForm,
      );
      if (response.statusCode != 200 && response.statusCode != 401) {
        return null;
      }
      jsonResponse = convert.jsonDecode(response.body);
    } catch (error) {
      jsonResponse = null;
    }
    return jsonResponse;
  }
}
