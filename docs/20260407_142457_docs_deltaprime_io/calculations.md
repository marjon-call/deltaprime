---
source: https://docs.deltaprime.io/liquidity-pools/interest/calculations
crawled_at: 2026-04-07T14:24:57.989781
---

circle-info

Interest rates model might change to reflect the market. Stay in the loop in our Discord. InIn the near future this static model, will be updated to a dynamic interest rate model, to automatically reflect supply and demand.

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#calculating-borrowing-interest)    Calculating borrowing interest

The borrowing rate RtR\_{t}Rt​is based on the current pool utilisation. It is a segmented (piecewise-linear) function defined by [utilisation breakpoints](https://docs.deltaprime.io/liquidity-pools/interest/calculations#utilisation-breakpoints), [slopes](https://docs.deltaprime.io/liquidity-pools/interest/calculations#slope) and the [offsets](https://docs.deltaprime.io/liquidity-pools/interest/calculations#offset).

Rb={a1∗u+b1if u<=u1,a2∗u+b2if u1<u<=u2,a3∗u+b3if u2<u<=u3,a4∗u+b4if u>u3Rb−borrowing rateu−pool utilisationa1,2,3,4−slopesb1,2,3,4−offsetsu1,2,3−utilisation breakpoints \ R\_{b} = \\begin{cases} a\_{1}\*u +b\_{1} & \\quad \\text{if } u <= u\_{1},\\\ a\_{2}\*u +b\_{2} & \\quad \\text{if } u\_{1}<u <= u\_{2},\\\ a\_{3}\*u +b\_{3} & \\quad \\text{if } u\_{2}<u <= u\_{3},\\\ a\_{4}\*u +b\_{4} & \\quad \\text{if } u > u\_{3} \\end{cases} \ \\\ \\\ R\_{b} - \\text{borrowing rate}\\\ u - \\text{pool utilisation}\\\ a\_{1,2,3,4}-\\text{slopes}\\\ b\_{1,2,3,4}-\\text{offsets}\\\ u\_{1,2,3}-\\text{utilisation breakpoints}\\\ Rb​=⎩⎨⎧​a1​∗u+b1​a2​∗u+b2​a3​∗u+b3​a4​∗u+b4​​if u<=u1​,if u1​<u<=u2​,if u2​<u<=u3​,if u>u3​​Rb​−borrowing rateu−pool utilisationa1,2,3,4​−slopesb1,2,3,4​−offsetsu1,2,3​−utilisation breakpoints

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#utilisation-breakpoints)    **Utilisation** Breakpoints

The utilisation breakpoints define the points at which the [slope](https://docs.deltaprime.io/liquidity-pools/interest/calculations#slope) should change. They are tuned to ensure ideal pool utilisation, and might change in the future. For both stables and non-stables, ideal utilisation ratio is set at 75%. For USDC that ratio is set at 85%.

By having multiple utilisation breakpoints instead of just one, DeltaPrime creates an optimal utilisation range. Instead of suddenly increasing the slope, there are ranges, to stabilize the interest rate around the ideal pool utilisation.

Non-stables (AVAX, ARB, etc)

Stables (USDC, DAI, etc)

u1u\_1u1​

0.6

0.6

u2u\_2u2​

0.8

0.8

u3u\_3u3​

0.9

0.9

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#slope)    **Slope**

The slope defines the steepness with which the interest rates rise. In the beginning, it equals 0 (a constant function) to ensure low borrowing APR and encourage borrowing. In the second range rates moderately rise.The ideal pool utilisation percentage is in this range. In the third part, rates grow rapidly to encourage deposits and repayments and keep liquidity available for withdrawals. In the final range, liquidity must be freed up to bring the utilization back to a healthy ratio. In this last part rates grow with exceptional speed.

Non-stables (AVAX, ARB, etc)

Stables (USDC, DAI, etc)

a1a\_{1}a1​

0.050

0.167

a2a\_{2}a2​

0.200

0.250

a3a\_{3}a3​

0.500

1.000

a4a\_{4}a4​

29.800

6.500

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#offset)    Offset

If we combine the utilisation breakpoints with the [desired interest rates](https://docs.deltaprime.io/liquidity-pools/interest/calculations#graphs), there needs to be an offset to make the graph connect. The following numbers are the result of the formula which brings the full graph together.

Non-stables (AVAX, ARB, etc)

Stables (USDC, DAI, etc)

​
b1b\_1b1​

0

0

​
b2b\_2b2​

-0.090

-0.050

​
b3b\_3b3​

-0.330

-0.650

​
b4b\_4b4​

-26.700

-5.600

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#calculating-deposit-rate)    Calculating deposit rate

Deposit rate is calculated based on current borrowing rate and pool utilisation and balances total interests of all borrowers and all depositors.

Rd=Rb∗uRd−deposit rateR\_d = R\_b \* u\\\ R\_d - \\text{deposit rate}\\\ Rd​=Rb​∗uRd​−deposit rate

### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#graphs)    Graphs

#### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#non-stables)    Non-stables

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FZze0Y0GIHYF0U9mh06fz%252FScreen%2520Shot%25202023-06-01%2520at%252013.38.03.png%3Falt%3Dmedia%26token%3D77100c7d-6f18-47fe-a4b1-fa8a6c31293a&width=768&dpr=3&quality=100&sign=663ea6f6&sv=2)

Non-stable interest graph, "utilisation -> borrowing interest -> depositing interest":
60% -> 3% -> 1.8%;
80% -> 7% -> 5.6%;
90% -> 12% -> 10.8%;
100% -> 310% -> 310%

#### [hashtag](https://docs.deltaprime.io/liquidity-pools/interest/calculations\#stables)    Stables

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FIiImie5tDncky5FNfQKD%252FScreen%2520Shot%25202023-06-01%2520at%252013.45.01.png%3Falt%3Dmedia%26token%3D7d235594-ab60-4b03-9417-b4c04d52a3ea&width=768&dpr=3&quality=100&sign=d7d7dc69&sv=2)

Stable interest graph, "utilisation -> borrowing interest -> depositing interest":
60% -> 10% -> 6%;
80% -> 15% -> 12%;
90% -> 25% -> 22.5%;
100% -> 90% -> 90%

[PreviousReasoningchevron-left](https://docs.deltaprime.io/liquidity-pools/interest/reasoning) [NextPrime Accountchevron-right](https://docs.deltaprime.io/prime-brokerage-account/prime-account)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject