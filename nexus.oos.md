# Out of Scope

> Source: HackenProof Bug Bounty Program — DeltaPrime Smart Contracts
> https://hackenproof.com/programs/deltaprime-smart-contracts

---

## Out-of-Scope Targets (per HackenProof bounty)

The following files are explicitly listed as out-of-scope targets on the bounty page:

### RecoveryManager.sol
src/RecoveryManager.sol

### VestingDistributor.sol
src/VestingDistributor.sol

### Token contracts (contracts/facets/token/*)
src/token/Prime.sol
src/token/Prime_L2.sol
src/token/PrimeBridge.sol
src/token/sPrime.sol
src/token/sPrimeImpl.sol
src/token/sPrimeUniswap.sol
src/token/sPrimeUniswapImpl.sol
src/token/vPrime.sol
src/token/vPrimeController.sol
src/token/vPrimeControllerArbitrum.sol
src/token/vPrimeControllerAvalanche.sol
src/token/NonfungibleNFT/PositionManager.sol

### UniswapV3Facet.sol (Avalanche)
src/facets/avalanche/UniswapV3Facet.sol

---

## Out-of-Scope Vulnerability Types (per HackenProof bounty)

The following classes of findings are explicitly excluded from the bounty program:

- **Theoretical vulnerabilities without any proof or demonstration** — all submissions must include a working PoC
- **Temporary freeze of funds** — only permanent loss of funds qualifies
- **Old compiler version** — Solidity compiler version age is not a valid finding
- **The compiler version is not locked** — pragma flexibility is not a valid finding
- **Vulnerabilities in imported contracts** — issues in OpenZeppelin, RedStone, Uniswap, or other lib/ dependencies are out of scope
- **Code style guide violations** — formatting, naming conventions, etc.
- **Redundant code** — unused code or dead code paths
- **Gas optimizations** — efficiency improvements without security impact
- **Best practice issues** — informational findings that don't lead to loss of funds

---

## Mock / Test Contracts

These are test-only contracts not deployed to production:

src/mock/AntiReentrantDiamondStorage.sol
src/mock/DepositSwapMock.sol
src/mock/DestructableContract.sol
src/mock/DoubleBorrowExecInSingleTx.sol
src/mock/IMockIntegrationVault.sol
src/mock/MockBorrowersRegistry.sol
src/mock/MockPoolDepositSwap.sol
src/mock/MockSmartLoanLogicFacetSetValues.sol
src/mock/MockToken.sol
src/mock/MockToken6Decimals.sol
src/mock/MockTokenManager.sol
src/mock/MockUpgradedPool.sol
src/mock/MockUsd.sol
src/mock/MockVariableUtilisationRatesCalculator.sol
src/mock/MockVariableUtilisationRatesCalculatorChangedOffset.sol
src/mock/OpenBorrowersRegistry.sol
src/mock/ReentrantAttack.sol
src/mock/TestGmxV2.sol
src/mock/WAVAX.sol
src/mock/WETH9.sol
src/facets/mock/AssetsOperationsMock.sol
src/facets/mock/HealthMeterFacetMock.sol
src/facets/mock/MockDiamondCutFacet.sol
src/facets/mock/MockSolvencyFacetAlwaysSolvent.sol
src/facets/mock/SolvencyFacetMockArbitrum.sol
src/facets/mock/SolvencyFacetMockAvalanche.sol
src/facets/mock/UniswapV3FacetMock.sol
src/facets/PrimeLeverageFacetMock.sol
src/token/mock/sPrimeMock.sol
src/token/mock/vPrimeControllerArbitrumMock.sol
src/token/mock/vPrimeControllerAvalancheMock.sol
src/token/mock/vPrimeMock.sol

---

## Third-Party Libraries (lib/)

All code under `lib/` is imported dependency code and explicitly out of scope per the bounty rule "Vulnerabilities in imported contracts":

- lib/openzeppelin-contracts/ (v4.9.6)
- lib/openzeppelin-contracts-upgradeable/ (v4.9.6)
- lib/redstone-oracles-monorepo/
- lib/forge-std/
- lib/solidity-lib/ (Uniswap v2.1.0)
- lib/solidity-examples/ (LayerZero)
- lib/v3-core/ (Uniswap v1.0.0)
- lib/v3-periphery/ (Uniswap v1.3.0)

---

## Program Rules (per HackenProof bounty)

Additional constraints from the bounty program rules:

- **Chain vulnerabilities**: if you find chained vulnerabilities, only the highest severity is paid
- **The issue must lead to loss of funds** — findings that don't result in financial impact are excluded
- **Payments may be in PRIME tokens** with up to 1-year locked distribution
- DoS/DDoS vulnerabilities, social engineering attacks, and spam are excluded
- Automated scanner output without manual verification is not accepted
