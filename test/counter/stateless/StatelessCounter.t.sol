// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../../../src/Counter.sol";

contract StatelessCounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
    }
    
    function test_setNumber(uint256 a) public {
        a = bound(a, 0, type(uint256).max - 10); 
        counter.setNumber(a);

        if(a == 734532) {
            assertEq(counter.number(), 0);
        } else {
            assertEq(counter.number(), a);
        }
        
    
    }

}
