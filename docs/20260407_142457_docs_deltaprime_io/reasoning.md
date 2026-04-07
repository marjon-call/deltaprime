---
source: https://docs.deltaprime.io/liquidity-pools/interest/reasoning
crawled_at: 2026-04-07T14:24:57.989375
---

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/reasoning\#pool-utilisation)    Pool utilisation

DeltaPrime interest rate model is optimised to achieve high pool utilisation and simultaneously manage liquidity risk. High pool utilisation has several benefits. It leads to:

- More capital efficiency

- Lower spreads for borrowers/depositors

- Faster DeltaPrime TVL/TVU scaling


Yet a highly utilised pool also lowers the buffer until a liquidity crunch occurs. The lower the risk of a liquidity crunch, the higher the ideal pool utilisation ratio. To evaluate the ideal pool utilisation ratio, and the interest rate surrounding this utilisation ratio, two variables are taken into account:

- Opportunity cost

- Volatility of asset


### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/reasoning\#opportunity-cost)    Opportunity cost

Future borrowing rates can be anticipated depending on an asset's opportunities within DeltaPrime. Before the GLP integration, the best rates on USDC (without impermanent loss) rarely exceeded 4-5%. Because of this, the mean rate for USDC tended to be lower than the rate of AVAX. With the integration, new opportunities arose, shifting the demand for USDC, and demanding a different interest rate model.

Of course, opportunity cost can also come from missed capital gains. When there is bullish sentiment, the mean interest rate for USDC can be higher than for AVAX. With bearish sentiment, this reverses.

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/reasoning\#asset-volatility)    Asset volatility

The risk of a liquidity crunch on an asset is also dependent on the volatility of that asset. An asset that is in the middle of a crash tends to be in high demand (if only to sell). Borrowers will want to borrow and sell that asset, whereas depositors would want to retrieve and sell their assets to manage their risk. An asset with a higher chance of dropping significantly in value, should have this reflected in its interest rates. This is not only to incentivize repayments at a high utilization rate but also to pay a fair price to the depositors, willing to lend out their assets during volatile times. In DeltaPrime this means that USDC is allowed to have a lower final interest rate than AVAX.

[PreviousInterestchevron-left](https://docs.deltaprime.io/liquidity-pools/interest) [NextCalculationschevron-right](https://docs.deltaprime.io/liquidity-pools/interest/calculations)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject