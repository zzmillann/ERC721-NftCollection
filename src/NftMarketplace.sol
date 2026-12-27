// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;


import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

contract NftMarketplace is ERC721, Ownable {
using Strings for uint256;


uint256 public currentCounterId;
uint256 public totalSupply;
string  public baseUri;

event NftMinted(address indexed to, uint256 indexed tokenId);




constructor (string memory name_ , string memory symbol_, string memory baseUri_) ERC721( name_ ,  symbol_) Ownable(msg.sender){

totalSupply = 100;
baseUri = baseUri_;

}


function mint (address to_ ) external onlyOwner {

    require (currentCounterId  < totalSupply , "Limit tokens NFT ");

    uint256 id = currentCounterId;

    currentCounterId += 1;

    _safeMint(to_, id);

    emit NftMinted(to_, id);
}



   function _baseURI() internal view override virtual returns (string memory) {
        return baseUri;
    }


        function tokenURI(uint256 tokenId) public override view virtual returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return bytes(baseURI).length > 0 ? string.concat(baseURI, tokenId.toString() , ".json")  : "";
    }
}

