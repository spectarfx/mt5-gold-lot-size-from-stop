# MT5 Gold Lot Size From Stop

A free, open-source MetaTrader 5 script that calculates the **lot size** from the cash you accept to lose and your stop distance, and shows how many such losses fit inside your own **daily loss limit**. It uses the symbol's tick value, so it works for gold (XAUUSD) as well as FX pairs and indices.

Single file: [`LotFromStopDailyRoom.mq5`](LotFromStopDailyRoom.mq5). Read-only: it opens, modifies or closes nothing. Every number is typed by you.

![Script result on a chart](screenshot.png)

## How it works

- Lot = cash at risk / loss per lot at the stop (stop distance plus optional slippage points, using the symbol's tick value and tick size).
- The lot is rounded down to the symbol's volume step; a result below the broker minimum is flagged, above the maximum is capped.
- If you enter your daily loss limit, it shows how many full losses of that size the limit allows.
- The result is shown on the chart and in the Experts log.

## Installation

1. In MetaTrader 5, open **File > Open Data Folder** and go to `MQL5\Scripts\`.
2. Copy `LotFromStopDailyRoom.mq5` there, open it in MetaEditor and press **Compile** (F7).
3. Drag the script onto the chart of the symbol you trade and fill in the inputs.

## Inputs

| Input | Meaning |
|---|---|
| Cash you accept to lose | Account currency |
| Stop distance | Points |
| Extra points for slippage | Optional |
| Your own daily loss limit | 0 = not shown |

## Limitations

- A gap or slippage can make the real loss larger than planned.
- Tick value comes from your broker and can differ between brokers and account currencies.

## License

MIT. See [LICENSE](LICENSE).

## More free MT5 tools

- [MT5 Daily Loss Lock (Lite)](https://github.com/spectarfx/mt5-daily-loss-lock-lite) - locks the trading day at your daily loss limit
- [MT5 Daily Loss Planner](https://github.com/spectarfx/mt5-daily-loss-planner) - breach level and room left today
- [MT5 Prop Challenge Dashboard](https://github.com/spectarfx/mt5-prop-challenge-dashboard) - daily loss, floor, target and trading days in one panel
- [MT5 Gold Lot Size From Stop](https://github.com/spectarfx/mt5-gold-lot-size-from-stop) - lot size from your cash risk and stop distance

Free web calculators and guides: https://spectarfx.com/gh

Trading involves high risk of loss. These are tools, not signals or advice.
