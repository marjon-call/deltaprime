---
source: https://docs.deltaprime.io/protocol/efficiency
crawled_at: 2026-04-07T14:24:57.982140
---

Unique to DeltaPrime is its Diamond Beacon Proxy pattern. This pattern allows us to:

- Rapidly scale the protocol

- Infinitely scale the protocol

- Reduce setup costs


### [hashtag](https://docs.deltaprime.io/protocol/efficiency\#diamond-beacon-proxy-pattern)    Diamond Beacon Proxy Pattern

The Deployment of Dedicated Smart Contracts is one of the core innovations of the DeltaPrime protocol, essential for providing undercollateralized loans. Deploying these logic filled contracts would normally be an expensive operation. An additional challenge would arise when trying to add integrations to DeltaPrime, as these contracts would be unable to interact with newly implemented features.

These challenges are overcome by the use of a beacon proxy pattern. Instead of redeploying the same smart contract over and over again, one "blueprint" (beacon) smart contract is deployed to the network. This contract contains all necessary logic and integrations. Prime Accounts use this contract to perform any logical operations, at the same time being able to keep their state separated. This state holds all personal information of the Prime Account, like the tokens and stakes. This solution is cheaper than deploying all of the contract logic for every Prime Account. It also allows for upgrading contracts, enabling users to interact with new integrations when they are deployed to DeltaPrime. This is what makes DeltaPrime future-proof.

This video from DeltaPrime cofounder Kamil Muca explains in-depth what this pattern is, the benefits it provides, and how it works.

Shine Bright like an EIP-2535 Diamond: Kamil Muca, Delta Prime I Avalanche Summit II - YouTube

Tap to unmute

[Shine Bright like an EIP-2535 Diamond: Kamil Muca, Delta Prime I Avalanche Summit II](https://www.youtube.com/watch?v=hB3f-DueXHc) [Avalanche](https://www.youtube.com/channel/UCScsLTtz5DCwJodZ8ht9KNA)

![thumbnail-image](https://yt3.ggpht.com/tLj3qsQtftsLAEW2rfGqZgRQQRCyvrRYk9cqdzBuQDCSw6Umh4bJ5DDZpbXdYbhycf-CWnrcPg=s68-c-k-c0x00ffffff-no-rj)

Avalanche28.8K subscribers

[Watch on](https://www.youtube.com/watch?v=hB3f-DueXHc)

The Diamond Beacon Proxy model explained, May 5th 2023.

[PreviousDecentralizationchevron-left](https://docs.deltaprime.io/protocol/decentralization) [NextSecuritychevron-right](https://docs.deltaprime.io/protocol/security)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject