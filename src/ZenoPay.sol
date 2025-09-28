// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract ZenoPay is ERC20 {
    constructor(address _relayer) ERC20("Zeno Pay", "ZENO") {}

    // CAUCTION for demo only
    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }

    function transferValue(
        address from,
        address to,
        uint value
    ) external payable {
        _transfer(from, to, value);
    }

    function is2FARequired(
        address from,
        uint256, // not needed since we decode from data
        bytes calldata data
    ) public view returns (bool) {
        // Require at least selector + 3 arguments
        require(data.length >= 4 + 32 * 3, "Invalid data");

        // Skip the first 4 bytes (function selector) and decode the rest
        (address _from, address _to, uint256 _value) = abi.decode(
            data[4:],
            (address, address, uint256)
        );

        // Only apply rule if it's the same `from` address
        if (_from != from) {
            return false;
        }

        uint256 threshold = 10 * 10 ** decimals();
        return _value > threshold;
    }
}
