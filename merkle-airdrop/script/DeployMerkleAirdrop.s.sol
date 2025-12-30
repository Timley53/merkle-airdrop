// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {Script} from "../lib/forge-std/src/Script.sol";
import {MerkleAirdrop , IERC20} from "../src/MerkleAirdrop.sol";
import {BagelToken} from "../src/BagelToken.sol";
 

contract DeployMerkleAirdrop is Script {
    bytes32 public ROOTS = 0x8e2fed73ccd6b2c6a18cb32a14b1bc06ef3725e16f7a273c31e8e6e5aa7f76a2;
    // address public owner= makeAddr("owner");
        MerkleAirdrop markleAirdrop;
        BagelToken bagelToken;
        uint256 private s_amountToTransfer = 4 * 25 * 1e18;

    function deployMerkleContract() public returns(BagelToken, MerkleAirdrop){
        vm.startBroadcast();
        bagelToken = new BagelToken();
        markleAirdrop = new MerkleAirdrop(ROOTS, IERC20(address(bagelToken)));
        bagelToken.mint(bagelToken.owner(), s_amountToTransfer);
        bagelToken.transfer(address(markleAirdrop), s_amountToTransfer);
        vm.stopBroadcast();
    }

    function run() public returns(BagelToken, MerkleAirdrop ) {
    return deployMerkleContract();
    }
}



contract DeployBagelToken is Script {
    BagelToken bagelToken;
    function run() public {
        vm.startBroadcast();
        bagelToken = new BagelToken();
        vm.stopBroadcast();
    }
}

contract ApproveBagelToken is Script {
    function run() public {
        vm.startBroadcast(0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266);
        BagelToken(0x5FbDB2315678afecb367f032d93F642f64180aa3).approve(address(0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266), 100000);
        vm.stopBroadcast();
    }
}