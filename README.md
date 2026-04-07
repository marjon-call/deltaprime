# DeltaPrime Security Review

Decentralized prime brokerage protocol on Avalanche and Arbitrum. Undercollateralized borrowing (up to 5x leverage) using Diamond Beacon Proxy pattern with Dedicated Smart Contracts per borrower.

## Build

```bash
forge build
```

## Test

```bash
forge test
```

## PoC Template

See `test/PoC.t.sol` for a ready-to-use fork test template with live contract addresses for both chains. See `poc.md` for usage guidance.

## Scope

See `nexus.scope.md` for in-scope files and `nexus.oos.md` for out-of-scope files.

## Documentation

See `docs-overview.md` for a full protocol summary including architecture, security measures, tokenomics, admin roles, and trust assumptions.
