// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MinimalERC4626 is ERC4626 {
    constructor(
        IERC20 asset_,
        string memory name_,
        string memory symbol_
    ) ERC4626(asset_) ERC20(name_, symbol_) {}

    // Increase virtual share supply to prevent inflation attack
    function _decimalsOffset() internal pure override returns (uint8) {
        return 1;
    }
}

/*
shares = assets * totalSupply / totalAssets


shares = deposit * ratio
ratio = totalShares/totalAssets
shares = assets * totalSupply / totalAssets

assets refer to the amount the user is depositing
totalSupply refers to the number of shares that exist.
totalAssets refers to the underlaying amount of value inside the vault.

To counterattack the first depositAttack we need the vault to have an initial state instead of 0. So we create a new formula for first deposits:

shares = assets * (totalSupply + virtualShares)
         --------------------------------------
         (totalAssets + virtualAssets)


virtualShares = 10 ** decimalsOffSet

Formula to counter attack first depositAttack:

shares = assets * (totalSupply + 10 ** _decimalsOffset())
         -----------------------------------------------
         (totalAssets + 1)

*/
