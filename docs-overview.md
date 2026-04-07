# DeltaPrime Protocol Overview

> Summarized from [docs.deltaprime.io](https://docs.deltaprime.io/) -- crawled 2026-04-07

---

## What is DeltaPrime?

DeltaPrime is a decentralized **prime brokerage** protocol on **Avalanche** and **Arbitrum**. It provides undercollateralized borrowing (up to 5x leverage) by keeping borrowed funds inside a personal, dedicated smart contract (DSC) rather than sending them to the borrower's wallet. This allows trustless lending without traditional credit checks while maintaining capital efficiency far beyond overcollateralized platforms like Aave.

- **Depositors** lend single assets into liquidity pools and earn yield, protected by liquidation bots.
- **Borrowers** deposit collateral (min 10% ratio), borrow from pools, and invest across whitelisted DeFi protocols -- all within their Prime Account.
- **Integrated protocols** receive TVL and cashflow from DeltaPrime borrowers.

---

## Architecture

### Diamond Beacon Proxy Pattern

DeltaPrime uses an **EIP-2535 Diamond + Beacon Proxy** pattern:

- One "blueprint" beacon contract holds all logic (facets).
- Each Prime Account is a lightweight proxy pointing to the beacon.
- Facets can be added/replaced/removed via `diamondCut()`, enabling infinite scalability and upgradability.
- Reduces deployment cost per Prime Account.

### Dedicated Smart Contracts (DSC)

Each borrower gets their own on-chain DSC. Funds (collateral + borrowed) live in this contract. The borrower controls what investments to make, but the contract enforces protocol safety rules (solvency checks, withdrawal guard, whitelisted protocols). DSCs eliminate single-point-of-failure risk and prevent fund commingling.

### Cross-Margin

Prime Accounts are fully cross-margin: health is calculated over the entire portfolio of passive and active investments, across all borrowed pools and asset types.

---

## Security Measures

### Liquidations
- If a Prime Account's health drops to 0%, it is partially liquidated to restore solvency.
- Currently **only whitelisted liquidation bots** can perform liquidations.
- Protocol-owned bots handle small accounts (>$50) even at a loss, covered by the insurance/stability pool.
- Liquidation bonus is paid by the liquidated Prime Account.

### Solvency Checks
- Every transaction is checked post-execution; if it would make the account insolvent, it reverts.
- Borrowing is limited to a minimum health of 10% to buffer against rapid price swings.

### Withdrawal Guard
- Withdrawals are only permitted if the Prime Account holds the **nominal number** of borrowed tokens in its balance.
- This is a no-oracle solution that prevents value extraction even if oracle prices are manipulated.

### Protocol Gatekeeping
- Borrowed funds can only be used in **whitelisted protocols**. The team (and eventually DAO governance) decides integrations.
- New integrations are announced at least 7 days before going live.

### Asset Whitelisting
- Tokens with borrowing power must be **liquid** (>$1M liquidity), **stable** (<5% price change in 30s over past year), and **protected from DEX price manipulation** (oracle-backed pricing).
- Token-specific borrowing power (0x to 5x) and global token exposure caps limit risk.

### Token Exposure Protection
- Each token has a maximum borrowing power based on liquidity, stability, and manipulation resistance.
- Global Token Caps limit total protocol-wide exposure to any single asset.

### Depositor Exposure Selector
- Depositors can control their risk exposure.

### Oracle Price Data
- Uses **RedStone oracle** with 10-second update intervals.
- DEX-oracle price deviation check: if AMM price differs >3% from oracle, the transaction reverts.
- The Withdrawal Guard provides an additional no-oracle safety layer.

### Third-Party Security
- **Hexagate**: Real-time on-chain threat monitoring and automated contract pausing.
- **Atomica**: Permissionless insurance pools for DeltaPrime depositors.
- **FCShield**: Independent economic activity monitoring and control system.
- **Ledger Works**: On-chain activity monitoring and market irregularity alerts.

### Stability Pool
- Protocol-owned insurance pool (~$1.6M POL + $700K Atomica at time of docs).
- Covers depositor losses from exploits/bugs. Borrower reimbursement is discretionary.
- Built from protocol revenue; future user-facing stability pools planned.

### Internal Security
- **24-hour timelock** on all code deployments (planned upgrade to 72 hours).
- **2/3 multisig** (founding team) required for code upgrades and treasury transactions.
- **Hardware wallets** for all protocol updates.
- **Doxxed founding team** (LinkedIn profiles on landing page).
- Auditors also check for centralization risks.

### Audits
- 10 audits completed: 4 by PeckShield, 1 by Piotr Szlachciak, 1 by Chainsulting, 1 by ABDK, 1 by BlockSec, 2 by AstraSec.
- Internal audits led by advisor Jakub Wojciechowski (ex-OpenZeppelin).

### Bug Bounty
- Up to **$250,000** rewards via HackenProof (Critical: $100K-$250K, High: $100K, Medium: $10K, Low: $1K).
- Scope: `deltaprime-contracts-v2` at tag `v1.0.0`.
- Out of scope from bounty: `RecoveryManager.sol`, `VestingDistributor.sol`, `contracts/facets/token/*`, `UniswapV3Facet.sol`.
- Payments may be in PRIME tokens with up to 1-year lock.
- Issues must lead to loss of funds; theoretical vulns without PoC are out of scope.

---

## Tokenomics

### $PRIME
- Standard ERC20 token. Used for speculation and as input to create $sPRIME.
- **Flexible emission** schedule based on current price, using single-sided liquidity on Trader Joe / Uniswap v3.
- **Community Owned Liquidity (COL)**: 10% of supply provided at TGE. Controlled by a 2/3 multisig with 30-day timelock.

### $sPRIME
- Receipt token representing a $PRIME LP position (AVAX-PRIME on Avalanche, ETH-PRIME on Arbitrum).
- Active $sPRIME holders earn 33% of protocol revenue.
- Used to pay for Prime Features and mint Governance Power.
- Temporarily decommissioned due to liquidity depth; Prime Features paid with staked PRIME instead.

### Distribution & Vesting
- Token distribution and vesting schedule detailed in docs (community, team, investors, etc.).

### Governance Power
- Users can quantify their stake and influence decisions. Full DAO autonomy planned over time.

---

## Business Model

- **Liquidation fees** and **10% success fee** (current revenue).
- Future fees: transaction fee (~0.015%), interest spread (~15% on paid interest), PRIME Feature charges.
- H1 2024 revenue: $2.75M from liquidations alone.

### Prime Features
- Premium brokerage services purchasable with PRIME: fee reductions, higher leverage, more tokens, statistics, notifications.

---

## Integrations

### Protocols

**Avalanche**: Trader Joe (AMM), Trader Joe LB (concentrated liquidity), Yield Yak (yield aggregator + DEX aggregator), Velora/Paraswap (DEX aggregator), GMX v2 (perpetual DEX).
Indirect: Aave, Benqi, Gogopool.

**Arbitrum**: GMX v1 (GLP), GMX v2 (GM), Trader Joe LB, Beefy, Yield Yak, Penpie.
Indirect: Wombex, Wombat, Pendle.

### Supported Tokens

**Avalanche** (borrowable, 5x): WAVAX, USDC, BTC.b, WETH.e, USDt. Non-borrowable: GLP, sAVAX, GMX (5x power), JOE (4x), QI/PNG/PTP (0x).

**Arbitrum** (borrowable, 5x): WETH, USDC, ARB, WBTC. Upcoming: USDT, DAI, FRAX, LINK. Non-borrowable: USDC.e, UNI, GMX, GLP, wstETH (all 5x power).

---

## Deployed Contracts

### Avalanche (verified on Snowtrace)

| Contract | Address |
|---|---|
| SmartLoanDiamondBeacon | `0x2916B3bf7C35bd21e63D01C93C62FB0d4994e56D` |
| SmartLoansFactoryTUP | `0x3Ea9D480295A73fd2aF95b4D96c2afF88b21B03D` |
| TokenManagerTUP | `0xF3978209B7cfF2b90100C6F87CEC77dE928Ed58e` |
| DiamondCutFacet | `0x5EfFfdeD487B62ba912A9BdE3536ABAb0c703818` |
| OwnershipFacet | `0x10CC67F62d7869Ee3d48da50E0945e48aD68a859` |
| SolvencyFacetProd | `0x05fF7CA3aE0f6B8F110069aD31425e173df7A5Dc` |
| SmartLoanLiquidationFacet | `0xBf98E0BDA81263eC6A4C2829E8c5d3CE665Be421` |
| AssetsOperationsFacet | `0x5ddeb4AcFC36DC92A581E4154ab97335fbd4d064` |
| AssetsExposureController | `0x9f0798AF8eDb4b91301E6716948aE813Db31fb95` |
| WavaxPoolTUP | `0xD26E504fc642B96751fD55D3E68AF295806542f5` |
| UsdcPoolTUP | `0x2323dAC85C6Ab9bd6a8B5Fb75B0581E31232d12b` |
| BtcPoolTUP | `0x475589b0Ed87591A893Df42EC6076d2499bB63d0` |
| EthPoolTUP | `0xD7fEB276ba254cD9b34804A986CE9a8C3E359148` |
| UsdtPoolTUP | `0xd222e10D7Fe6B7f9608F14A8B5Cf703c74eFBcA1` |

### Arbitrum (verified on Arbiscan)

| Contract | Address |
|---|---|
| SmartLoanDiamondBeacon | `0x62Cf82FB0484aF382714cD09296260edc1DC0c6c` |
| SmartLoansFactoryTUP | `0xFf5e3dDaefF411a1dC6CcE00014e4Bca39265c20` |
| TokenManagerTUP | `0x0a0D954d4b0F0b47a5990C0abd179A90fF74E255` |
| DiamondCutFacet | `0x44ac7Fdf6726777fa23cd39bA26a69593803CC77` |
| OwnershipFacet | `0x8F1374641d3Cd7896c29E905346a9630260770B2` |
| SolvencyFacetProd | `0xE4f74717fba81709439493Daf6DaD9a355d9Dbc8` |
| SmartLoanLiquidationFacet | `0x686E838a3733a2400E94dc41338e55dec52893a0` |
| AssetsExposureController | `0x565Fd824c52014b8FC48Dd74508c256F4916C00A` |
| WethPoolTUP | `0x0BeBEB5679115f143772CfD97359BBcc393d46b3` |
| UsdcPoolTUP | `0x8FE3842e0B7472a57f2A2D56cF6bCe08517A1De0` |
| ArbPoolTUP | `0x2B8C610F3fC6F883817637d15514293565C3d08A` |

---

## Admin Roles & Trust Assumptions

The following privileged roles exist in the codebase. Understanding their powers is critical for evaluating centralization risk.

### 1. Contract Owner (TRUSTED)

**Access control**: `DiamondStorageLib.enforceIsContractOwner()` / `onlyOwner` modifier

**Powers**:
- Execute `diamondCut()` -- add, replace, or remove any facet function (full upgrade authority)
- Whitelist and delist liquidators
- Set pause method exemptions (which functions work during pause)
- Set protocol parameters (token borrowing power, exposure caps, etc.)
- Manage integrations and whitelisted assets
- Propose ownership transfer (two-step: `proposeBeaconOwnershipTransfer()` + `acceptBeaconOwnership()`)

**Trust level**: **HIGH** -- effectively controls the entire protocol. Per docs, this is a **2/3 multisig** of the founding team behind a **24-hour timelock**. A compromised or malicious owner can upgrade all Prime Account logic, potentially draining funds after the timelock period.

### 2. Pause Admin (TRUSTED)

**Access control**: `DiamondStorageLib.enforceIsPauseAdmin()`

**Powers**:
- Can `pause()` and `unpause()` the entire protocol without owner approval
- Can execute pause even when protocol is already paused (pause method is exempt)
- Two-step transfer: `proposeBeaconPauseAdminOwnershipTransfer()` + `acceptBeaconPauseAdminOwnership()`

**Trust level**: **HIGH** -- emergency kill-switch. Intended for rapid response (e.g., Hexagate integration). Cannot upgrade logic but can freeze all user operations. A malicious pause admin could grief the protocol by keeping it paused indefinitely.

### 3. Whitelisted Liquidators (SEMI-TRUSTED)

**Access control**: `onlyWhitelistedLiquidators()` modifier (checked via `LiquidationStorage.isLiquidatorWhitelisted()`)

**Powers**:
- Liquidate insolvent accounts (`liquidateLoan()`, `snapshotInsolvency()`, `clearInsolvencySnapshot()`)
- Remove unsupported owned assets and staked positions from accounts
- Add owned assets to accounts
- Unfreeze frozen accounts (`unfreezeAccount()`)
- Execute ParaSwap swaps before liquidation (`paraSwapBeforeLiquidation()`)
- Liquidate Prime debt (`liquidatePrimeDebt()`)

**Trust level**: **MEDIUM** -- can only act on insolvent accounts (health < 0%), but have broad powers over those accounts. Cannot operate on solvent accounts. Whitelisted/delisted by the owner. Cannot have active loans themselves.

### 4. GMX V2 Keeper (EXTERNAL)

**Access control**: `onlyGmxV2Keeper()` modifier, verified against GMX V2 RoleStore

**Powers**:
- Execute GMX V2 callbacks: `afterDepositExecution()`, `afterWithdrawalExecution()`, `afterDepositCancellation()`, `afterWithdrawalCancellation()`, `afterGasWithdrawal()`

**Trust level**: **EXTERNAL DEPENDENCY** -- these are GMX protocol keepers, not DeltaPrime-controlled. DeltaPrime trusts GMX's keeper infrastructure. A compromised GMX keeper could potentially manipulate callback execution on DeltaPrime accounts with GMX positions.

### 5. sPRIME Operator (TRUSTED)

**Access control**: `onlyOperator()` modifier in sPrime / sPrimeUniswap contracts

**Powers**:
- Call `mintForUserAndLock()` -- mint sPRIME tokens with lock periods for arbitrary users

**Trust level**: **MEDIUM** -- can mint locked sPRIME tokens. Set by the contract owner. Limited to token operations, not core lending logic.

### 6. Prime Account Owner (USER)

**Access control**: `onlyOwner` on individual DSC (the borrower's own account)

**Powers**:
- Full control over their own Prime Account investments (swap, LP, farm, borrow, repay)
- Subject to solvency checks, withdrawal guard, and whitelisted protocol restrictions
- 24-hour cooldown after ownership transfer before withdrawals allowed
- Same-block borrow restriction prevents flash-loan-style attacks

**Trust level**: **SELF** -- users control only their own funds. Protocol safety rails prevent self-harm beyond collateral loss.

### Trust Summary

| Role | Controller | Trust Level | Risk if Compromised |
|---|---|---|---|
| Contract Owner | 2/3 multisig + 24h timelock | HIGH | Full protocol takeover after timelock |
| Pause Admin | Separate key (likely Hexagate) | HIGH | Protocol freeze / griefing |
| Whitelisted Liquidators | Owner-managed whitelist | MEDIUM | Manipulation of insolvent accounts |
| GMX V2 Keeper | GMX protocol (external) | EXTERNAL | Callback manipulation on GMX positions |
| sPRIME Operator | Owner-appointed | MEDIUM | Unauthorized sPRIME minting |
| Prime Account Owner | Individual user | SELF | Loss limited to own collateral |

**Key observation**: No on-chain timelock or multisig contract was found in the codebase itself -- these are described in docs but would need to be verified on-chain by checking the actual owner addresses of the deployed beacon contracts.
