import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';

enum TypeScreen { uikit, onBoarding, dashboard }

class UIKitModels {
  final String? name;
  final String? description;
  final String? heroImage;
  final List<String>? detailImages;
  final bool? isPremium;
  final String? github;
  final String? purchaseLink;
  final VoidCallback? navigateDemo;
  final List<FeaturesModel>? features;
  final TypeScreen? type;

  UIKitModels({
    this.name,
    this.description,
    this.heroImage,
    this.detailImages,
    this.isPremium,
    this.github,
    this.purchaseLink,
    this.navigateDemo,
    this.features,
    this.type,
  });
}

class UIKitModel {
  final String? name;
  final int? totalScreen;
  final String? image;
  final VoidCallback? navigation;
  final TypeScreen? type;

  UIKitModel({
    this.name,
    this.totalScreen,
    this.image,
    this.navigation,
    this.type,
  });
}

class FeaturesModel {
  final IconData? icon;
  final String? value;

  FeaturesModel({this.icon, this.value});
}
