// SPDX-License-Identifier: MIT


pragma solidity ^0.8.24;

import {NftMarketplace} from "../src/NftMarketplace.sol";
import {Script} from "forge-std/Script.sol";

contract DeployNftMarketplace  is Script {


    function run() external  returns (NftMarketplace) {

        vm.startBroadcast();

        string memory name_ = "Blockchain Accelerator NFT";
        string  memory symbol_ = "BAM";
        string memory baseUri_ = "ipfs://bafybeiflnietr6hb734nxg2dnrb6k4m26ixfz4d3bednkuqtahokzoocje/"; 

        NftMarketplace nftmark = new NftMarketplace(name_ , symbol_ , baseUri_);

        vm.stopBroadcast();


        return nftmark;
    }




}