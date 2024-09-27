import 'package:dozen_diamond/global/models/api_request_response.dart';

class AccountInfoBarDetailsResponse extends ApiRequestResponse {
  bool? status;
  String? message;
  Data? data;

  AccountInfoBarDetailsResponse({this.status, this.message, this.data});

  AccountInfoBarDetailsResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data().fromJson(json['data']) : null;
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data extends ApiRequestResponse {
  int? accountId;
  String? accountRealizedProfit;
  int? accountUserId;
  String? accountCashLeft;
  String? accountCashDeposit;
  String? accountCashGain;
  String? accountFundsInPlay;
  String? accountUnallocatedCash;
  String? accountCashLeftInActiveLadders;
  String? accountCashNeededForActiveLadders;
  String? accountExtraCashLeft;
  String? accountExtraCashGenerated;
  String? accountCashForNewLadders;
  String? accountUnsoldStocksCashGain;
  List<PositionValueRequiredParameters>? positionValueRequiredParameters;
  List<UnrealizedProfitRequiredParameters>? unrealizedProfitRequiredParameters;
  List<CurrentPrices>? currentPrices;

  Data(
      {this.accountId,
      this.accountRealizedProfit,
      this.accountUserId,
      this.accountCashLeft,
      this.accountCashDeposit,
      this.accountCashGain,
      this.accountFundsInPlay,
      this.accountUnallocatedCash,
      this.accountCashLeftInActiveLadders,
      this.accountCashNeededForActiveLadders,
      this.accountExtraCashLeft,
      this.accountExtraCashGenerated,
      this.accountCashForNewLadders,
      this.accountUnsoldStocksCashGain,
      this.positionValueRequiredParameters,
      this.unrealizedProfitRequiredParameters,
      this.currentPrices});

  Data fromJson(Map<String, dynamic> json) {
    accountId = json['account_id'];
    accountRealizedProfit = json['account_realized_profit'];
    accountUserId = json['account_user_id'];
    accountCashLeft = json['account_cash_left'];
    accountCashDeposit = json['account_cash_deposit'];
    accountCashGain = json['account_cash_gain'];
    accountFundsInPlay = json['account_funds_in_play'];
    accountUnallocatedCash = json['account_unallocated_cash'];
    accountCashLeftInActiveLadders =
        json['account_cash_left_in_active_ladders'];
    accountCashNeededForActiveLadders =
        json['account_cash_needed_for_active_ladders'];
    accountExtraCashLeft = json['account_extra_cash_left'];
    accountExtraCashGenerated = json['account_extra_cash_generated'];
    accountCashForNewLadders = json['account_cash_for_new_ladders'];
    accountUnsoldStocksCashGain = json['account_unsold_stocks_cash_gain'];
    if (json['position_value_required_parameters'] != null) {
      positionValueRequiredParameters = <PositionValueRequiredParameters>[];
      json['position_value_required_parameters'].forEach((v) {
        positionValueRequiredParameters!
            .add(new PositionValueRequiredParameters().fromJson(v));
      });
    }
    if (json['unrealized_profit_required_parameters'] != null) {
      unrealizedProfitRequiredParameters =
          <UnrealizedProfitRequiredParameters>[];
      json['unrealized_profit_required_parameters'].forEach((v) {
        unrealizedProfitRequiredParameters!
            .add(new UnrealizedProfitRequiredParameters().fromJson(v));
      });
    }
    if (json['currentPrices'] != null) {
      currentPrices = <CurrentPrices>[];
      json['currentPrices'].forEach((v) {
        currentPrices!.add(new CurrentPrices().fromJson(v));
      });
    }
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['account_id'] = this.accountId;
    data['account_realized_profit'] = this.accountRealizedProfit;
    data['account_user_id'] = this.accountUserId;
    data['account_cash_left'] = this.accountCashLeft;
    data['account_cash_deposit'] = this.accountCashDeposit;
    data['account_cash_gain'] = this.accountCashGain;
    data['account_funds_in_play'] = this.accountFundsInPlay;
    data['account_unallocated_cash'] = this.accountUnallocatedCash;
    data['account_cash_left_in_active_ladders'] =
        this.accountCashLeftInActiveLadders;
    data['account_cash_needed_for_active_ladders'] =
        this.accountCashNeededForActiveLadders;
    data['account_extra_cash_left'] = this.accountExtraCashLeft;
    data['account_extra_cash_generated'] = this.accountExtraCashGenerated;
    data['account_cash_for_new_ladders'] = this.accountCashForNewLadders;
    data['account_unsold_stocks_cash_gain'] = this.accountUnsoldStocksCashGain;
    if (this.positionValueRequiredParameters != null) {
      data['position_value_required_parameters'] =
          this.positionValueRequiredParameters!.map((v) => v.toJson()).toList();
    }
    if (this.unrealizedProfitRequiredParameters != null) {
      data['unrealized_profit_required_parameters'] = this
          .unrealizedProfitRequiredParameters!
          .map((v) => v.toJson())
          .toList();
    }
    if (this.currentPrices != null) {
      data['currentPrices'] =
          this.currentPrices!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PositionValueRequiredParameters extends ApiRequestResponse {
  int? postnId;
  String? postnTotalQuantity;
  String? postnTicker;
  int? postnTickerId;
  int? postnUserId;
  String? postnCashLeft;

  PositionValueRequiredParameters(
      {this.postnId,
      this.postnTotalQuantity,
      this.postnTicker,
      this.postnTickerId,
      this.postnUserId,
      this.postnCashLeft});

  PositionValueRequiredParameters fromJson(Map<String, dynamic> json) {
    postnId = json['postn_id'];
    postnTotalQuantity = json['postn_total_quantity'].toString();
    postnTicker = json['postn_ticker'];
    postnTickerId = json['postn_ticker_id'];
    postnUserId = json['postn_user_id'];
    postnCashLeft = json['postn_cash_left'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postn_id'] = this.postnId;
    data['postn_total_quantity'] = this.postnTotalQuantity;
    data['postn_ticker'] = this.postnTicker;
    data['postn_ticker_id'] = this.postnTickerId;
    data['postn_user_id'] = this.postnUserId;
    data['postn_cash_left'] = this.postnCashLeft;
    return data;
  }
}

class UnrealizedProfitRequiredParameters extends ApiRequestResponse {
  int? tradeId;
  String? tradeExecutionPrice;
  String? tradeUnsettledTradeUnits;
  String? tradeTicker;
  int? tradeTickerId;
  int? tradeUserId;

  UnrealizedProfitRequiredParameters(
      {this.tradeId,
      this.tradeExecutionPrice,
      this.tradeUnsettledTradeUnits,
      this.tradeTicker,
      this.tradeTickerId,
      this.tradeUserId});

  UnrealizedProfitRequiredParameters fromJson(Map<String, dynamic> json) {
    tradeId = json['trade_id'];
    tradeExecutionPrice = json['trade_execution_price'];
    tradeUnsettledTradeUnits = json['trade_unsettled_trade_units'];
    tradeTicker = json['trade_ticker'];
    tradeTickerId = json['trade_ticker_id'];
    tradeUserId = json['trade_user_id'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trade_id'] = this.tradeId;
    data['trade_execution_price'] = this.tradeExecutionPrice;
    data['trade_unsettled_trade_units'] = this.tradeUnsettledTradeUnits;
    data['trade_ticker'] = this.tradeTicker;
    data['trade_ticker_id'] = this.tradeTickerId;
    data['trade_user_id'] = this.tradeUserId;
    return data;
  }
}

class CurrentPrices extends ApiRequestResponse {
  int? ssTickerId;
  int? ssRegId;
  String? ssTicker;
  String? ssSimulatedPrice;

  CurrentPrices(
      {this.ssTickerId, this.ssRegId, this.ssTicker, this.ssSimulatedPrice});

  CurrentPrices fromJson(Map<String, dynamic> json) {
    ssTickerId = json['ss_ticker_id'];
    ssRegId = json['ss_reg_id'];
    ssTicker = json['ss_ticker'];
    ssSimulatedPrice = json['ss_simulated_price'];
    return this;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ss_ticker_id'] = this.ssTickerId;
    data['ss_reg_id'] = this.ssRegId;
    data['ss_ticker'] = this.ssTicker;
    data['ss_simulated_price'] = this.ssSimulatedPrice;
    return data;
  }
}
