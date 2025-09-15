import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../Data/Models/app.dart';
import '../../../Presentation/Screens/update.dart';

statusHandler(BuildContext context, Response response) async {
  switch (response.data['Status']) {
    case 900:
      {
        print('900');
      }
      break;
    case 901:
      {
        print('901');
      }
      break;
    case 902:
      {
        print('902');
      }
      break;
    case 903:
      {
        print('903');
      }
      break;
    case 904:
      {
        print('904');

        AppData updateData = AppData.fromMap(response.data['App']);

        await updateSheet(
          context: context,
          updateData: updateData,
          currentData: null,
        );
      }
      break;

    default:
      {}
      break;
  }
}

apiStatusHandler(BuildContext context, Response response) {
  switch (response.statusCode) {
    case 500:
      {
        print('500');
      }
      break;
    case 502:
      {
        print('502');
      }
      break;
    case 504:
      {
        print('504');
      }
      break;

    default:
      {}
      break;
  }
}
