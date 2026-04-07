---
source: https://docs.deltaprime.io/protocol/security/withdrawal-guard
crawled_at: 2026-04-07T14:24:57.983495
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FYPjuY6DqmBjTqtsQhGrX%252FScreen%2520Shot%25202023-08-14%2520at%252016.35.18.png%3Falt%3Dmedia%26token%3Ddc2ad84c-da93-4333-ad24-bd911c0f7d75&width=1248&dpr=3&quality=100&sign=23c26122&sv=2)

Protects

circle-check

- Depositor funds in case of price/oracle manipulation


### [hashtag](https://docs.deltaprime.io/protocol/security/withdrawal-guard\#withdrawal-guard)    Withdrawal guard

The Withdrawal guard is DeltaPrime's security powerhouse. Unique to DeltaPrime, it allows you to withdraw if, and only if, you have all your borrowed assets available in your balance. Next to the liquidation bots, this is DeltaPrime's strongest safety feature. In other liquidity protocols, if you can successfully manipulate the (perceived) price of a token, you can borrow and withdraw the rest of the liquidity on that platform, creating bad debt for the liquidity protocol in the process. A "highly profitable trading strategy".

DeltaPrime's withdrawal guard is an extra line of defense against such an attack. By only allowing withdrawals when the Prime Account owns the nominal number of tokens indebted to the protocol, inflating the "value" of a token becomes futile.

circle-check

The withdrawal guard is DeltaPrime's no-oracle solution. It guarantees withdrawals only happen in solvent accounts, without any dependency on our oracle.

**Example:**

Jane has deposited $30 USDC and borrowed 10 AVAX worth $10 each. Every other security measure fails simultaneously, and Jane manages to trick DeltaPrime into believing one AVAX is worth $0. Jane expects she can withdraw all borrowed AVAX (valued $100), as her debt seems to be $0. Theoretically, she could repay her borrowed amount, right?

The withdrawal guard kicks in: Jane tries to withdraw her borrowed AVAX and sees a message popping up: She needs to keep 10 nominal AVAX in her Prime Account in order to withdraw any funds. Jane borrows more, swaps, LPs and farms away, but until she has the nominal amount of tokens equal to the tokens borrowed, there is no way she can withdraw. She can only withdraw when the protocol is sure that she can repay her debt. Not theoretically, the exact funds should be there.

The withdrawal guard is a powerful tool that protects the protocol from bad debt, even in black swan events. For a borrower, this manual disassembling of your carefully created portfolio can feel restrictive, and are actively looking into solutions like a flash-repay function, which would automate this process for you.

#### [hashtag](https://docs.deltaprime.io/protocol/security/withdrawal-guard\#how-to-solve)    How to solve

If you encounter the Withdrawal Guard during a withdrawal attempt and need support in adhering to its rules, there is a tutorial right here: [Withdrawing & Withdrawal Guard](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard).

[PreviousAsset whitelistingchevron-left](https://docs.deltaprime.io/protocol/security/asset-whitelisting) [NextToken exposure protectionchevron-right](https://docs.deltaprime.io/protocol/security/token-exposure-protection)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject