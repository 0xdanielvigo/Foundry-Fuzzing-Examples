// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../../../../src/Counter.sol";

contract StatefulOpenCounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
        targetContract(address(counter));
    }

    function invariant_numberCantBe734532() public view { 
       assertNotEq(counter.number(), 734532);
    }

    function invariant_number2CanOnlyBeSetToValueLessEqualThanNumberPlus10() public view {
        assertLe(counter.number2(), counter.number() + 10);
        assertGe(counter.number2(), counter.number());
    }
    

}