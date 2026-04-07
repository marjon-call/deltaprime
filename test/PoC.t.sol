// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.17;

import "forge-std/Test.sol";

// ============================================================
//                    MINIMAL INTERFACES
// ============================================================

interface IPool {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function decimals() external view returns (uint8);
    function symbol() external view returns (string memory);
    function name() external view returns (string memory);
    function totalSupplyCap() external view returns (uint256);
    function tokenAddress() external view returns (address);
    function depositIndex() external view returns (address);
    function borrowIndex() external view returns (address);
    function ratesCalculator() external view returns (address);
    function borrowersRegistry() external view returns (address);
    function poolRewarder() external view returns (address);
    function tokenManager() external view returns (address);
    function totalBorrowed() external view returns (uint256);
    function getBorrowed(address _user) external view returns (uint256);
    function getDepositRate() external view returns (uint256);
    function getBorrowingRate() external view returns (uint256);
    function getFullPoolStatus() external view returns (uint256[5] memory);
    function getLockedBalance(address account) external view returns (uint256);
    function isWithdrawalAmountAvailable(address account, uint256 amount) external view returns (bool);
    function deposit(uint256 _amount) external;
    function depositOnBehalf(uint256 _amount, address _of) external;
    function withdraw(uint256 _amount) external;
    function borrow(uint256 _amount) external;
    function repay(uint256 amount) external;
    function lockDeposit(uint256 amount, uint256 lockTime) external;
    function transfer(address to, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
}

interface ISmartLoansFactory {
    function owner() external view returns (address);
    function smartLoanDiamond() external view returns (address);
    function ownersToLoans(address) external view returns (address);
    function loansToOwners(address) external view returns (address);
    function getAllLoans() external view returns (address[] memory);
    function getLoanForOwner(address _user) external view returns (address);
    function createLoan() external returns (address);
}

interface ISmartLoanDiamondBeacon {
    function owner() external view returns (address);
    function implementation() external view returns (address);
    function implementation(bytes4 funcSignature) external view returns (address);
    function getStatus() external view returns (bool);
    function canBeExecutedWhenPaused(bytes4 methodSig) external view returns (bool);
}

interface IDiamondCut {
    enum FacetCutAction { Add, Replace, Remove }
    struct FacetCut {
        address facetAddress;
        FacetCutAction action;
        bytes4[] functionSelectors;
    }
}

interface ITokenManager {
    function owner() external view returns (address);
    function getAllPoolAssets() external view returns (bytes32[] memory);
    function getAllTokenAssets() external view returns (bytes32[] memory);
    function getPoolAddress(bytes32 _asset) external view returns (address);
    function getAssetAddress(bytes32 _asset, bool allowInactive) external view returns (address);
    function debtCoverage(address) external view returns (uint256);
    function isTokenAssetActive(address token) external view returns (bool);
    function getSupportedTokensAddresses() external view returns (address[] memory);
    function tokenAddressToSymbol(address) external view returns (bytes32);
}

interface ISmartLoanViewFacet {
    function getContractOwner() external view returns (address);
    function getProposedOwner() external view returns (address);
    function getAllOwnedAssets() external view returns (bytes32[] memory);
    function getTotalAssetsValue() external view returns (uint256);
    function getSupportedTokensAddresses() external view returns (address[] memory);
    function getBalance(bytes32 _asset) external view returns (uint256);
    function getPercentagePrecision() external view returns (uint256);
}

interface ISolvencyFacet {
    function getDebt() external view returns (uint256);
    function getThresholdWeightedValue() external view returns (uint256);
    function isSolvent() external view returns (bool);
    function canRepayDebtFully() external view returns (bool);
    function getHealthRatio() external view returns (uint256);
}

interface ISmartLoanLiquidationFacet {
    function isLiquidatorWhitelisted(address _liquidator) external view returns (bool);
    function getMaxLiquidationBonus() external view returns (uint256);
}

interface IIndex {
    function getIndex() external view returns (uint256);
    function getIndexedValue(uint256 value, address user) external view returns (uint256);
}

interface ILinearIndex {
    function getIndex() external view returns (uint256);
}

interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function decimals() external view returns (uint8);
    function symbol() external view returns (string memory);
    function name() external view returns (string memory);
    function transfer(address to, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

interface IAddressProvider {
    function owner() external view returns (address);
    function getSmartLoansFactory() external view returns (address);
    function getTokenManager() external view returns (address);
    function getDiamondBeacon() external view returns (address);
}

// ============================================================
//                       PoC TEST
// ============================================================

contract PoCTest is Test {
    // ===================== AVALANCHE C-CHAIN =====================
    // RPC: https://api.avax.network/ext/bc/C/rpc  (chainId: 43114)

    // --- Core Contracts (PROXY ADDRESSES - use these) ---
    address constant AVAX_SMART_LOANS_FACTORY = 0x3Ea9D480295A73fd2aF95b4D96c2afF88b21B03D;   // SmartLoansFactoryTUP
    address constant AVAX_TOKEN_MANAGER       = 0xF3978209B7cfF2b90100C6F87CEC77dE928Ed58e;   // TokenManagerTUP
    address constant AVAX_DIAMOND_BEACON      = 0x2916B3bf7C35bd21e63D01C93C62FB0d4994e56D;   // SmartLoanDiamondBeacon (not proxied)

    // --- Pool Proxies (Avalanche) - live addresses from TokenManager ---
    address constant AVAX_WAVAX_POOL = 0xaa39f39802F8C44e48d4cc42E088C09EDF4daad4;  // AVAX Pool
    address constant AVAX_USDC_POOL  = 0x8027e004d80274FB320e9b8f882C92196d779CE8;  // USDC Pool
    address constant AVAX_ETH_POOL   = 0x2A84c101F3d45610595050a622684d5412bdf510;  // ETH Pool
    address constant AVAX_BTC_POOL   = 0x70e80001bDbeC5b9e932cEe2FEcC8F123c98F738;  // BTC Pool
    address constant AVAX_USDT_POOL  = 0x1b6D7A6044fB68163D8E249Bce86F3eFbb12368e;  // USDT Pool

    // --- Index Proxies (Avalanche) ---
    address constant AVAX_WAVAX_BORROW_INDEX  = 0x7201e8cB96fF5bDfa69377f2F29a21027FF7dBB1;
    address constant AVAX_WAVAX_DEPOSIT_INDEX = 0xaB764b1E960E346a7f5c8CC92D5750D0F0782aD2;
    address constant AVAX_USDC_BORROW_INDEX   = 0x93a0F1d983aE56ab19fE72961842e9e576830E80;
    address constant AVAX_USDC_DEPOSIT_INDEX  = 0x58Da820738d3bC3583566ECFc5660B176AC446A6;

    // --- Token Contracts (Avalanche) ---
    address constant AVAX_PRIME          = 0x33C8036E99082B0C395374832FECF70c42C7F298;
    address constant AVAX_VPRIME_PROXY   = 0x228a19fC13932C67D538fEba858359E369e5a197;  // vPrimeUP
    address constant AVAX_SPRIME_PROXY   = 0xd38C5cEca20Fb43503E108ed8d4CaCA5B57E730E;  // SPrimeUP
    address constant AVAX_VPRIME_CTRL    = 0x9289D0B4A3723b6F69b03e79fE9BfC79982764b8;  // vPrimeControllerUP
    address constant AVAX_PRIME_VESTING  = 0xE2C255Ed407fda4BDe67Fd9cBEe72654F6A09e3b;

    // --- Other (Avalanche) ---
    address constant AVAX_DEPOSIT_SWAP   = 0x1162c93FE4B4C10fA94144730C6b921DEe40B942;  // DepositSwapAvalancheTUP
    address constant AVAX_TIMELOCK       = 0x25f9e3afD6EBEa3D8eb108cEa3b70344117860B0;

    // --- Common Avalanche Tokens ---
    address constant WAVAX = 0xB31f66AA3C1e785363F0875A1B74E27b85FD66c7;
    address constant AVAX_USDC  = 0xB97EF9Ef8734C71904D8002F8b6Bc66Dd9c48a6E;
    address constant AVAX_USDt  = 0x9702230A8Ea53601f5cD2dc00fDBc13d4dF4A8c7;
    address constant AVAX_WETH  = 0x49D5c2BdFfac6CE2BFdB6640F4F80f226bc10bAB;
    address constant AVAX_WBTC  = 0x152b9d0FdC40C096757F570A51E494bd4b943E50;  // BTC (WBTC.e)

    // ===================== ARBITRUM =====================
    // RPC: https://arb1.arbitrum.io/rpc  (chainId: 42161)

    // --- Core Contracts (PROXY ADDRESSES) ---
    address constant ARB_SMART_LOANS_FACTORY = 0x97f4C81Be9edD44953Da7A1F289D30d3a47F6E4E;  // SmartLoansFactoryTUP
    address constant ARB_TOKEN_MANAGER       = 0x4f032CC36B72D934551bc0395Df17162eF92D8D9;  // TokenManagerTUP
    address constant ARB_DIAMOND_BEACON      = 0x968f944e9c43FC8AD80F6C1629F10570a46e2651;  // SmartLoanDiamondBeacon
    address constant ARB_ADDRESS_PROVIDER    = 0x6Aa0Fe94731aDD419897f5783712eBc13E8F3982;  // AddressProviderTUP

    // --- Pool Proxies (Arbitrum) - live from TokenManager ---
    address constant ARB_WETH_POOL = 0x5BFEBc501fC929Aaa152d9EE1196B0A80D8BfdbD;  // WethPoolTUP (ETH)
    address constant ARB_USDC_POOL = 0xDD38021d3FB132B644708ee37cbbBfB2269aD3E9;  // UsdcPoolTUP (USDC)

    // --- Token Contracts (Arbitrum) ---
    address constant ARB_PRIME_L2        = 0x3De81CE90f5A27C5E6A5aDb04b54ABA488a6d14E;
    address constant ARB_VPRIME_PROXY    = 0x45E31148C3061c6Dc565Cf0E3379a75C5b4478B8;  // vPrimeUP
    address constant ARB_VPRIME_CTRL     = 0xFCFfc7b7c181D5DC910cF34ac0763400C75Dc97e;  // vPrimeControllerUP

    // --- Other (Arbitrum) ---
    address constant ARB_TIMELOCK        = 0x2642A3901568DC0Ba39b5e10989dA224CFF7BA95;
    address constant ARB_DEPOSIT_SWAP    = 0x70deaA9C41cd696D22a075FD6994F498b56AC55b;  // DepositSwapArbitrumTUP

    // --- Common Arbitrum Tokens ---
    address constant ARB_WETH  = 0x82aF49447D8a07e3bd95BD0d56f35241523fBab1;
    address constant ARB_USDC  = 0xaf88d065e77c8cC2239327C5EDb3A432268e5831;
    address constant ARB_ARB   = 0x912CE59144191C1204E64559FE8253a0e49E6548;

    function setUp() public {
        // Fork Avalanche C-Chain by default
        // Use AVALANCHE_RPC_URL env var; fallback to public RPC
        string memory rpcUrl = vm.envOr("AVALANCHE_RPC_URL", string("https://api.avax.network/ext/bc/C/rpc"));
        vm.createSelectFork(rpcUrl);

        // To fork Arbitrum instead, uncomment below:
        // string memory arbRpc = vm.envOr("ARBITRUM_RPC_URL", string("https://arb1.arbitrum.io/rpc"));
        // vm.createSelectFork(arbRpc);
    }

    function test_PoC() public {
        // Write your exploit here
    }
}
