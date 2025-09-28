// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RelayerEntryPoint {
    struct Tx {
        address from;
        address to;
        uint256 value;
        bytes data;
        uint8 v;
        bytes32 r;
        bytes32 s;
    }

    event Executed(
        address indexed from,
        address indexed to,
        uint256 value,
        bytes data
    );

    function sendBatch(Tx[] calldata txs) external {
        for (uint256 i = 0; i < txs.length; i++) {
            Tx calldata t = txs[i];

            // must match node.go makeTxHash
            bytes32 hash = keccak256(
                abi.encodePacked(t.from, t.to, t.value, t.data)
            );

            address signer = ecrecover(hash, t.v, t.r, t.s);
            require(signer == t.from, "Invalid TSS signature");

            (bool ok, ) = t.to.call{value: t.value}(t.data);
            require(ok, "Tx execution failed");

            emit Executed(t.from, t.to, t.value, t.data);
        }
    }
}
