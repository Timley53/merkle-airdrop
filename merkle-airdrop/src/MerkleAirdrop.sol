// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {IERC20, SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {MerkleProof} from "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";
import {EIP712} from "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";


/**
 * @title Merkle Airdrop
 * @author Timileyin Adedokun
 * @notice 
 */


contract MerkleAirdrop  is EIP712{
    using SafeERC20 for IERC20;

    // error ===============
    error MerkleAirdrop___InvalidProof();
    error MerkleAirdrop_AlreadyClaimed();
    error MerkleAirdrop_InvalidSignature();



    // ==========EVENTS=======
    event claimAirdrop( address indexed account, uint256 indexed amount);


    address[] claimers;

    bytes32 private constant MSSAGE_TYPEHASH = keccak256("AirdropClaim(address account, uint256 amount)");
    struct AirdropClaim{
        address account;
        uint256 amount;
    }

    bytes32 private immutable i_merkleRoot; // fiindout how the proofs are generated
    IERC20 private immutable i_airdropToken;
    mapping(address claimer => bool claimed) private s_hasClaimed;

    constructor(bytes32 merkleRoot, IERC20 airdropToken) EIP712("MerkleAirdrop", "1"){
        i_merkleRoot = merkleRoot;
        i_airdropToken = airdropToken;
    }

    function claim(address account, uint256 amount, bytes32[] calldata merkleProof,  uint8 v, bytes32 r, bytes32 s) external {
        if(s_hasClaimed[account]){
            revert MerkleAirdrop_AlreadyClaimed();
        }

    // this next line focuses on allowiing someone else to claim for a user, it does not mean the function caller gets the airdrop, they just gets to help pay our gas for claimingm, user provides a signature, which contains the amount and the address, we then confirm if the signature really does contain the address and the amount.
    if(!_isValidSignature(account, getMessage(account, amount), v, r, s)){
        revert MerkleAirdrop_InvalidSignature();
    }

        // this means per each leaves the account and amounts are what is stored.abi
        // question, can more than one data be stored in one leave ? Yes, and how does the actual representation looks in hashed fxn
        bytes32 leaf = keccak256(bytes.concat(keccak256(abi.encode(account, amount)))); // first question, why concat and not encodePacked, what makes the later not useful here.??
        if(!MerkleProof.verify(merkleProof,i_merkleRoot,leaf)){
            revert MerkleAirdrop___InvalidProof();
        } 

        s_hasClaimed[account] = true;
        emit claimAirdrop(account, amount);
        i_airdropToken.safeTransfer(account, amount);
    }

    function getMerkleRoot() external view returns(bytes32){
        return i_merkleRoot;
    }

    function getAirDropToken() external view returns(IERC20) {
        return i_airdropToken;
    }

    function getMessage(address account, uint256 amount) public view returns(bytes32) {
        return _hashTypedDataV4(
            keccak256(abi.encode(MSSAGE_TYPEHASH, AirdropClaim({account: account,amount: amount})))
        ); // i think its ethereum's signature move to hash together the results of: hash of the stringified struct type , with the real struct and its value.
    }
    function _isValidSignature(address account, bytes32 digest, uint8 v, bytes32 r, bytes32 s) internal pure returns(bool){
        (address actualSigner, ,) = ECDSA.tryRecover(digest, v,r,s);
        return actualSigner == account;
    }
}
// 0x184e30c4b19f5e304a89352421dc50346dad61c461e79155b910e73fd856dc72
// 0xA42CC8d921C25a6B2c9E838ED4C87Db24472f0FB