# PoC Guide - DeltaPrime

## Test Template

Use `test/PoC.t.sol` as your starting point. It contains:
- Minimal interfaces for all core contracts (IPool, ISmartLoansFactory, ISmartLoanDiamondBeacon, ITokenManager, ISolvencyFacet, etc.)
- Live proxy addresses for both **Avalanche C-Chain** and **Arbitrum**
- Common token addresses for both chains
- A `setUp()` that forks Avalanche by default (switch to Arbitrum by uncommenting the alternative fork)

## Running Tests

```bash
forge test --match-test test_PoC -vvvv
```

## Environment

RPC URLs are read from environment variables with public fallbacks:
- `AVALANCHE_RPC_URL` (default: `https://api.avax.network/ext/bc/C/rpc`)
- `ARBITRUM_RPC_URL` (default: `https://arb1.arbitrum.io/rpc`)

## Architecture Notes

- **Diamond Beacon Proxy**: Each Prime Account is a proxy that delegates to facets via the SmartLoanDiamondBeacon. All facet logic is shared across all accounts.
- **Dedicated Smart Contracts (DSC)**: Each borrower has their own proxy contract. Funds live there.
- **Cross-margin**: Health is computed over the full portfolio across all pools and assets.
- **Key access control**: `onlyOwner` (2/3 multisig + 24h timelock), `onlyWhitelistedLiquidators`, `onlyGmxV2Keeper`, `pauseAdmin`.

## Key Contracts

| Contract | Avalanche | Arbitrum |
|---|---|---|
| SmartLoansFactory (proxy) | `0x3Ea9D480295A73fd2aF95b4D96c2afF88b21B03D` | `0x97f4C81Be9edD44953Da7A1F289D30d3a47F6E4E` |
| SmartLoanDiamondBeacon | `0x2916B3bf7C35bd21e63D01C93C62FB0d4994e56D` | `0x968f944e9c43FC8AD80F6C1629F10570a46e2651` |
| TokenManager (proxy) | `0xF3978209B7cfF2b90100C6F87CEC77dE928Ed58e` | `0x4f032CC36B72D934551bc0395Df17162eF92D8D9` |

## Bug Bounty Rules (HackenProof)

- **Rewards**: $1,000 (Low) / $10,000 (Medium) / $100,000 (High) / $100,000-$250,000 (Critical)
- **In scope**: Unauthorized transactions, transaction manipulation, logic attacks, reentrancy, reordering
- **Out of scope**: Theoretical vulns without PoC, temporary freeze of funds, compiler version issues, imported contract vulns, gas optimizations, best practices
- **The issue must lead to loss of funds**
- **Payments may be in PRIME tokens** with up to 1-year lock
- **Chain vulnerabilities**: only highest severity paid
- All PoCs must demonstrate the vulnerability with a working Foundry test
