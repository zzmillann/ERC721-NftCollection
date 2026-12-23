// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;


import "../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";
contract NftMarketplace is ERC721, Ownable {

uint256 currentCounterId;
uint256 totalSupply;





constructor (string memory name_ , string memory symbol_) ERC721( name_ ,  symbol_) Ownable(msg.sender){

totalSupply = 100;

}


function mint (address to_ ) external onlyOwner {

    require (currentCounterId  < totalSupply , "Limit tokens NFT ");

    _safeMint(to_, currentCounterId);

    currentCounterId += 1;
}

}

