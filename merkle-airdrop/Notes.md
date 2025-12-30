From the looks of it, it seems we provide the merkleProofs as an immutable to its contract during deployment, This means we have already collected each data and made the proofs before deployemnts.

Ciara please, how can an account no accept ERC20 token. Its just an address, transfering it to the address will just create a balance for the address on the ERC20 token's contract unless, the address is an invalid non-EVM compatible address. apparantly we fix our imaginary problem using safeERC20 Transfer method. Inspect the function to undersand.

when we encode and hash, the abi for decoding, how do we get it, also when we encode a data what are the other datas it holds beyond the actual values. Inspect structure using chisel.

<!-- =tests -->

What situations arises to let users get someone else to sign for them?
what are sponsors in terms of gas payments?

why do we add --no-hash when signing something using cast

what happens when we use cast wallet sign?

Types of ways protocols like to get user's signature, vrs seperately or a single bytes signature to then be broken up later.

Find protocol codes and look specifically for how they implement signatures and proofs. This will help you greatly my guy

why is ECDSA try recover a better choice than ecrecover;

<!-- 0x8Bb5c598E88684ADe152a3C973f2d5ceff2743CA BGT -->
<!-- 0x9726070908742e0DdE81a8b434f2a3A70cb2ED40 BGAC -->
<!-- getMessage(address account, uint256 amount) -->

<!-- 0x35D2b886BA635F41dEb13015bb67Be592907C8A9 message hash unsigned 0xcb7066a2b866610cafb89628f32c3ded40c2fa693cfe6b450ff343fdeb08b689 -->
<!-- 0x8cd2aa7a99543beb7cca4bbde0d42e2b16c826f9276f1aac3b3d4fe7e68337c93a8e0e9ee645a285c1b0e7a3768bd6498e6a7d17e096197ccc7d1c2bc4e75c321b signed message-->

<!-- =============Prooooofs -->

this assumptions from OpenZeppelin i need to understand what it means and what it can cause if not followed
When processing the proof, the pairs \* of leaves & pre-images are assumed to be sorted. ||||OpenZeppellin assumes the leaves must have been sorted before offering it for processing.
