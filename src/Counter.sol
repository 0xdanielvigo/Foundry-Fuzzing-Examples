// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Counter {
    uint256 public number;
    
    //note, invariant
    //number2 can only be set to a value less equal than number + 10 and greater equal than number
    //so --> number <= number2 <= number + 10
    uint256 public number2 = 10;

    function setNumber(uint256 a) public {

        if (a == 734532) {
            return;
        } 
        
        number = a;

        number2 = number + 10;
    }

    function setNumberTwo(uint256 a) public {
        if (a > number + 10 || a < number) {
            return; 
        } else {
            number2 = a; 
        }
    }

}
