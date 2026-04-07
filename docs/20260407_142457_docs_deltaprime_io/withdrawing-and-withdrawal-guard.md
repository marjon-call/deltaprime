---
source: https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard
crawled_at: 2026-04-07T14:24:57.993000
---

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard\#withdrawal-guard)    Withdrawal guard

The [Withdrawal Guard](https://docs.deltaprime.io/protocol/security/withdrawal-guard) is one of DeltaPrime's main safety features, protecting depositor funds against known and unknown attacks. You can read more about the background of the withdrawal guard in [here](https://docs.deltaprime.io/protocol/security/withdrawal-guard). This segment discusses what to do if the withdrawal guard prevents withdrawing.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard\#the-origin)    The origin

> Not all 'borrowed' is covered by its 'balance'. Update missing balance(s) to withdraw. Read more.

When you get this message, it might help to see visually what this entails. If you were confused and pressed "Read more", you ended up here. Welcome! Here is what it means and how you solve it in order to withdraw:

Imagine you have 1000 USDC in your Prime Account with 300 borrowed USDt deposited in a farm:

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FcVtZ5FrgI7Vp1GdpveSe%252FScreenshot%25202023-10-02%2520at%252012.52.53.png%3Falt%3Dmedia%26token%3D7c53f4ad-e247-4afc-ab9e-9c340144b502&width=768&dpr=3&quality=100&sign=14bb29f6&sv=2)

There is 1000 USDC in the Prime Account, and $300 borrowed USDT farming. Withdrawing is unavailable right now.

If you try to withdraw any USDC, the withdrawal guard will prevent this. The following error message will be shown.

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252Fe7kFYRO9jhvtFuae7Z0T%252FScreenshot%25202023-10-02%2520at%252012.56.34.png%3Falt%3Dmedia%26token%3Dd00bfddc-4a5a-4853-98aa-ba7c12762463&width=768&dpr=3&quality=100&sign=8e0a3513&sv=2)

The Borrowed 300 USDT is not in the Balance. The withdrawal guard locked withdrawing.

This happens because some assets have borrowed value larger than the balance. While USDC is covered, with a Balance (1000) larger than Borrowed (0), for USDT, this is not the case. USDT's Balance (0) is smaller than Borrowed (300).

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard\#how-to-solve-this)    How to solve this

To unlock withdrawing, the Balance must be larger than the Borrowed for every borrowed asset. In this case, only USDT has been borrowed, so that asset needs to cover its Balance value by at least its Borrowed value.

There are two ways to solve this.

- Withdraw farmed or LP positions to increase the balance.

- Swap any other asset to the borrowed asset to increase the balance.


In this example, we swap 301 USDC for 301 USDT. This brings our balances to the following values:

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F1aisWuSvqvbFNuO2hySl%252FScreenshot%25202023-10-02%2520at%252013.04.25.png%3Falt%3Dmedia%26token%3D76754427-e326-4452-82ff-312d601af99e&width=768&dpr=3&quality=100&sign=808175b2&sv=2)

Now, all borrowed values are covered by all balances.

After the swap, we have USDC assets with a Balance (699) bigger than Borrowed (0), and we have USDT assets with Balance (301) bigger than Borrowed (300).

Success! Withdrawing is now unlocked.

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FjCIw2rZQEF9j2oFIRwMH%252FScreenshot%25202023-10-02%2520at%252013.10.41.png%3Falt%3Dmedia%26token%3Dec497051-15a4-40a7-a30d-df8ff1190b6f&width=768&dpr=3&quality=100&sign=7928eb63&sv=2)

Where we could not withdraw any USDC before, we can now withdraw all of our USDC if we want to.

[PreviousWithdrawing & Healthchevron-left](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-health) [NextStrategieschevron-right](https://docs.deltaprime.io/prime-brokerage-account/strategies)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject