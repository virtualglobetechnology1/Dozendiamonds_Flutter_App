     // LadderRestApiService()
      //     .getPositionById(ladderInfo.ladderId)
      //     .then((response) {
      // }).catchError((err) {
      //   restApiErrorDialog(context,
      //       error: err,
      //       // action: () => deleteLadder(ladderId),
      //       apiState: _apiStateProvider!);
      // });
      // ---------------------------------------------
  // void deleteLadder(int ladderId) async {
  //   try {
  //     final res = await LadderRestApiService().deleteLadder(DeleteLadderRequest(
  //       ladId: ladderId,
  //     ));
  //     Navigator.of(context).pushReplacement(MaterialPageRoute(
  //       builder: (context) => BottomNavigationbar(
  //         enableBackButton: false,
  //         enableMenuButton: true,
  //         bottomNavigatonIndex: 2,
  //         goToIndex: 1,
  //       ),
  //     ));
  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(
  //             res,
  //           ),
  //         ),
  //       );
  //     }
  //   } on HttpApiException catch (err) {
  //     print(err);
  //   }
  // }
