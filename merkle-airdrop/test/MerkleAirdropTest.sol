// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import { Test, console } from "forge-std/Test.sol";
import {MerkleAirdrop, IERC20} from "../src/MerkleAirdrop.sol";
import {BagelToken} from "../src/BagelToken.sol";
import {ZkSyncChainChecker} from "../lib/foundry-devops/src/ZkSyncChainChecker.sol";
import {DeployMerkleAirdrop} from "script/DeployMerkleAirdrop.s.sol";

contract MerkleAirdropTest is ZkSyncChainChecker, Test {
    MerkleAirdrop merkleAirdrop;
    BagelToken bagelToken;
    address user;
    uint256 userPrivKey;
    address public owner = makeAddr("owner");
    address public gasPayer = makeAddr("gasPayer");

    uint256 public AMOUNT = 25 * 1e18;

    bytes32 public ROOT = 0xaa5d581231e596618465a56aa0f5870ba6e20785fe436d5bfb82b08662ccc7c4;
    bytes32[] public PROOF = [      bytes32(0x0fd7c981d39bece61f7499702bf59b3114a90e66b51ba2c53abdf7b62986c00a),
bytes32(0xe5ebd1e1b5a5478a944ecab36a9a954ac3b6b8216875f6524caa7a1d87096576)];
// why two proofs, one for the proof itself, the other for its sibling hash.

    function setUp() public {
        if(!isZkSyncChain()){
            DeployMerkleAirdrop deployer = new DeployMerkleAirdrop();
            (bagelToken, merkleAirdrop) = deployer.deployMerkleContract();
        }

        vm.prank(owner);
        bagelToken = new BagelToken();
        merkleAirdrop = new MerkleAirdrop(ROOT, IERC20(address(bagelToken)));
        (user, userPrivKey) = makeAddrAndKey("user");

        // mint directly to aidrop contract
        vm.prank(owner);
        bagelToken.mint(address(merkleAirdrop), (AMOUNT * 4));
    }
    
    function testUsersCanClaim() public {
        uint256 startingBalance = IERC20(bagelToken).balanceOf(user);
        // we use this to prepare the message.// we hash the message struct type, with its actual struct and value.
        bytes32 digest = merkleAirdrop.getMessage(user, AMOUNT);


        // sign a mmessage
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(userPrivKey, digest);

        vm.prank(gasPayer); 
        merkleAirdrop.claim(user, AMOUNT,PROOF, v, r, s);

        // we need to offer user to sign the message,the gasPayer then uses the signed attestation to call the claim on behalf of user?



        uint256 endingBalance = IERC20(bagelToken).balanceOf(user);
        assertEq(endingBalance, startingBalance + AMOUNT);
    }


    function testApprove() public {
        // vm.prank(owner);
        // IERC20(bagelToken).approve(gasPayer, AMOUNT);
        BagelToken(bagelToken).stackWork(10);
    }

}

// 0x6B40903AB4f1348aaEd6DabFe293dd4786Eb4A75
// 0x 1a eb 10 a6 bfd2394cff645ef28d5454ca143405edadce9ad313a59a3e29a7751f