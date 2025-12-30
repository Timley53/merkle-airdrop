// SPDX-Licencse-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "../lib/forge-std/src/Script.sol";
import {MerkleAirdrop , IERC20} from "../src/MerkleAirdrop.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";

contract ClaimAirdrop is Script{
    // errror

    error  __ClaimAirdrop_Invalid_SignatureLength();


    address CLAIMING_ADDRESS = 0x35D2b886BA635F41dEb13015bb67Be592907C8A9;
    uint256 CLAIMING_AMOUNT = 25 * 1e18;
    bytes32 PROOF_ONE = 0x1ffb32531cea86c03d2b96a38b1a110ea619f092da4226d9b1c9a1319dc9a372;
    bytes32 PROOF_TWO = 0xe5ebd1e1b5a5478a944ecab36a9a954ac3b6b8216875f6524caa7a1d87096576;
    bytes32[] proof = [PROOF_ONE, PROOF_TWO];
    bytes private SIGNATURE = hex"8cd2aa7a99543beb7cca4bbde0d42e2b16c826f9276f1aac3b3d4fe7e68337c93a8e0e9ee645a285c1b0e7a3768bd6498e6a7d17e096197ccc7d1c2bc4e75c321b";
    // this is made using abi.encodePacked(), all the vrs are packed together.
    // why did we remove the 0x prefix from the signed message

    function claimAirdrop(address airdrop) public {
        vm.startBroadcast();
        (uint8 v, bytes32 r, bytes32 s) = splitSignature(SIGNATURE);
        MerkleAirdrop(airdrop).claim(CLAIMING_ADDRESS, CLAIMING_AMOUNT, proof, v, r, s);
        vm.stopBroadcast();
    }

    function splitSignature(bytes memory sig) public returns(uint8 v, bytes32 r, bytes32 s){
        require(sig.length == 65, "invalid signature length"); // break this down even more to understand how the length matters and how it is splitted
        if(sig.length != 65){
            revert __ClaimAirdrop_Invalid_SignatureLength();
        }
        assembly {
            r:= mload(add(sig, 32))
            s:= mload(add(sig, 64))
            v:= byte(0, mload(add(sig, 96)))
        }
    }
    function run() external{
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("MerkleAirdrop", block.chainid);
        claimAirdrop(mostRecentlyDeployed);
    }
}