 // SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;
 
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
 
 contract BagelToken is ERC20, Ownable {

        uint256 public x;
    constructor() ERC20("BagelToken", "BGT") Ownable(msg.sender){

    }

    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }
    function stackWork(uint256 a) public returns(uint256) {
        x = a;
        return a * 2;
    }
    
 }
//  0x d9 0d 48 2c