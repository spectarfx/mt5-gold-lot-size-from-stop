//+------------------------------------------------------------------+
//| LotFromStopDailyRoom.mq5                                         |
//| Free script: lot size from the cash you accept to lose and the   |
//| stop distance, plus how many such losses fit your own daily      |
//| limit. Uses the symbol's tick value, so it works for gold, FX    |
//| and indices. Read-only: it opens, modifies or closes nothing.    |
//| Every number is typed by you; nothing is preset as advice.       |
//+------------------------------------------------------------------+
#property copyright "Spectar FX"
#property link      "https://www.mql5.com/en/users/pveliki"
#property version   "1.00"
#property script_show_inputs
#property strict

input double InpRiskCash   = 100.0; // Cash you accept to lose on this trade (account currency)
input double InpStopPoints = 500;   // Stop distance in points
input double InpSlipPoints = 0;     // Extra points you allow for slippage
input double InpDailyLimit = 0.0;   // Your own daily loss limit (0 = not shown)

void OnStart()
  {
   string sym      = _Symbol;
   double tickVal  = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE_LOSS);
   double tickSize = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   double point    = SymbolInfoDouble(sym, SYMBOL_POINT);
   double step     = SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP);
   double vmin     = SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN);
   double vmax     = SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX);
   if(tickVal <= 0 || tickSize <= 0 || point <= 0)
     {
      Alert("Symbol data not available for ", sym, ". Open a chart of the symbol and try again.");
      return;
     }
   double stopPrice   = (InpStopPoints + InpSlipPoints) * point;
   double lossPerLot  = stopPrice / tickSize * tickVal;
   if(lossPerLot <= 0)
     {
      Alert("Stop distance must be greater than zero.");
      return;
     }
   double raw = InpRiskCash / lossPerLot;
   double lot = (step > 0) ? MathFloor(raw / step) * step : raw;
   string note = "";
   if(lot < vmin) { note = "  (below the broker minimum " + DoubleToString(vmin, 2) + ": trade not possible at this risk)"; }
   if(lot > vmax) { lot = vmax; note = "  (capped at the broker maximum)"; }
   double lossAtStop = lot * lossPerLot;
   string msg = StringFormat("%s  |  stop %.0f + %.0f points  |  loss per 1.00 lot: %.2f %s\n"
                             "Lot size (rounded down): %.2f%s\nLoss if the stop is hit: %.2f %s",
                             sym, InpStopPoints, InpSlipPoints, lossPerLot, AccountInfoString(ACCOUNT_CURRENCY),
                             lot, note, lossAtStop, AccountInfoString(ACCOUNT_CURRENCY));
   if(InpDailyLimit > 0 && lossAtStop > 0)
      msg += StringFormat("\nFull losses that fit your daily limit: %d", (int)MathFloor(InpDailyLimit / lossAtStop));
   msg += "\nA gap or slippage at your broker can exceed any stop.";
   Comment(msg);
   Print(msg);
  }
//+------------------------------------------------------------------+
