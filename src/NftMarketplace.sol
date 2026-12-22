// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;


import "../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";
contract NftMarketplace is ERC721, Ownable {

constructor (string memory name_ , string memory symbol_) ERC721( name_ ,  symbol_) Ownable(msg.sender){


}


function mint (address to_, uint256 id_) external onlyOwner {

    _safeMint(to_, id_);
}

}

