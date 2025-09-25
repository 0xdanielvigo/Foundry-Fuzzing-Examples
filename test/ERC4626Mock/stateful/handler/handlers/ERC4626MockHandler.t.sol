// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {ERC4626Mock} from "../../../../../src/ERC4626Mock.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract USDB is ERC20 {
    constructor() ERC20("USDB Token", "USDB") {}
}

contract ERC4626MockHandler is Test {

    ERC4626Mock public erc4626Mock;
    ERC20 public asset; 
 
    address internal user = makeAddr("user");

    uint256 public totalAssetsDeposited;
    uint256 public totalSharesOwnedByUsers;
    bool public isConvertionMaintainedBetweenAssetsAndShares = true; 

    constructor(ERC20 _asset, ERC4626Mock _erc4626Mock) {
        asset = _asset;
        erc4626Mock = _erc4626Mock;
    }

    // DEPOSIT
    // Unbounded
    function deposit_unbounded(uint256 assets) public {
        vm.startPrank(user); 
        deal(address(asset), user, assets); 
 
        asset.approve(address(erc4626Mock), assets);
 
        uint256 beforeBalance = asset.balanceOf(user);
 
        uint256 shares = erc4626Mock.deposit(assets, user);

        totalAssetsDeposited += assets;
        totalSharesOwnedByUsers += shares;
 
        assertEq(asset.balanceOf(user), beforeBalance - assets);
        assertEq(asset.balanceOf(address(erc4626Mock)), assets);
        assertEq(erc4626Mock.balanceOf(user), shares);
        vm.stopPrank();
    }

    // Bounded
    function deposit_bounded(uint256 assets) external {
        assets = bound(assets, 0, 100e18); 
        deposit_unbounded(assets);
    }


    // MINT
    // Unbounded
    function mint_unbounded(uint256 shares) public {
        vm.startPrank(user); 
        uint256 assets = erc4626Mock.previewMint(shares);
        deal(address(asset), user, assets); 
 
        asset.approve(address(erc4626Mock), assets);
 
        uint256 beforeBalance = asset.balanceOf(user);
 
        erc4626Mock.deposit(assets, user);

        totalAssetsDeposited += assets;
        totalSharesOwnedByUsers += shares;
 
        assertEq(asset.balanceOf(user), beforeBalance - assets);
        assertEq(asset.balanceOf(address(erc4626Mock)), assets);
        assertEq(erc4626Mock.balanceOf(user), shares);
        vm.stopPrank();
    }

    // Bounded
    function mint_bounded(uint256 shares) external {
        shares = bound(shares, 0, 100e18); 
        mint_unbounded(shares);
    }


    // WITHDRAW 
    // Unbounded
    function withdraw_unbounded(uint256 assets) public {
        vm.startPrank(user); 
        uint256 shares = erc4626Mock.previewWithdraw(assets);
        deal(address(erc4626Mock), user, shares); 
 
        erc4626Mock.withdraw(assets, user, user);

        totalAssetsDeposited -= assets;
        totalSharesOwnedByUsers -= shares;
 
        assertEq(asset.balanceOf(user), assets);
        assertEq(asset.balanceOf(address(erc4626Mock)), 0);
        assertEq(erc4626Mock.balanceOf(user), 0);
        vm.stopPrank();
    }

    // Bounded
    function withdraw_bounded(uint256 assets) external {
        assets = bound(assets, 0, totalAssetsDeposited); 
        withdraw_unbounded(assets);
    }


    // REDEEM
    // Unbounded
    function redeem_unbounded(uint256 shares) public {
        vm.startPrank(user); 
        deal(address(erc4626Mock), user, shares); 
 
        uint256 assets = erc4626Mock.redeem(shares, user, user);

        totalAssetsDeposited -= assets;
        totalSharesOwnedByUsers -= shares;
 
        assertEq(asset.balanceOf(user), assets);
        assertEq(asset.balanceOf(address(erc4626Mock)), 0);
        assertEq(erc4626Mock.balanceOf(user), 0);
        vm.stopPrank();
    }

    // Bounded
    function redeeem_bounded(uint256 shares) external {
        uint256 maxShares = erc4626Mock.convertToShares(totalAssetsDeposited);
        shares = bound(shares, 0, maxShares); 
        redeem_unbounded(shares);
    }

    function setIsConversionMaintainedBetweenAssetsAndShares() public {
        uint256 assets = erc4626Mock.convertToAssets(totalSharesOwnedByUsers);
        if (assets != totalAssetsDeposited) {
            isConvertionMaintainedBetweenAssetsAndShares = false;
        }

        uint256 shares = erc4626Mock.convertToShares(totalAssetsDeposited);
        if (shares != totalSharesOwnedByUsers) {
            isConvertionMaintainedBetweenAssetsAndShares = false;   
        }

    }

    
    

}