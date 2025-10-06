import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobileflutter_1/controllers/football_controller.dart';
import 'package:mobileflutter_1/models/football_model.dart';

class FootballEditController extends GetxController {
  final txtName = TextEditingController();
  final txtPosition = TextEditingController();
  final txtNumber = TextEditingController();

  late int index;
  late FootballModel player;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    index = args['index'] ?? 0;
    player = args['player'] as FootballModel;

    setData(player);
  }

  void setData(FootballModel player) {
    txtName.text = player.name;
    txtPosition.text = player.position;
    txtNumber.text = player.number.toString();
  }

  void saveData() {
    final controller = Get.find<FootballController>();
    controller.players[index] = FootballModel(
      profileImage: player.profileImage,
      name: txtName.text,
      position: txtPosition.text,
      number: int.tryParse(txtNumber.text) ?? 0,
    );

    Get.back();
    Get.snackbar(
      "Success",
      "Player updated successfully",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
