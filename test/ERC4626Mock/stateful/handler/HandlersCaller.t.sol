// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {ERC4626Mock} from "../../../../src/ERC4626Mock.sol";
import {ERC4626MockHandler} from "./handlers/ERC4626MockHandler.t.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract USDB is ERC20 {
    constructor() ERC20("USDB Token", "USDB") {}
}

contract HandlersCaller is Test {

    ERC4626Mock public erc4626Mock;
    ERC4626MockHandler public erc4626MockHandler;
    ERC20 public asset;

    function setUp() public {
        asset = new USDB(); 
        erc4626Mock = new ERC4626Mock(address(asset));
        erc4626MockHandler = new ERC4626MockHandler(asset, erc4626Mock);
        targetContract(address(erc4626MockHandler));
    }

    function invariant_totalAssets() public view {
        assertEq(erc4626MockHandler.erc4626Mock().totalAssets(), erc4626MockHandler.totalAssetsDeposited());
    }

    function invariant_totalSupply() public view {
        assertEq(erc4626MockHandler.erc4626Mock().totalSupply(), erc4626MockHandler.totalSharesOwnedByUsers());
    }

    function invariant_convertionBetweenAssetsAndSharesIsMaintained() public view {
        assertEq(erc4626MockHandler.isConvertionMaintainedBetweenAssetsAndShares(), true);
    }
}