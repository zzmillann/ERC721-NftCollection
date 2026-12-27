// SPDX-License-Identifier: MIT


pragma solidity ^0.8.24;

import {NftMarketplace} from "../src/NftMarketplace.sol";
import {Script} from "forge-std/Script.sol";

contract DeployNftMarketplace  is Script {


    function run() external  returns (NftMarketplace) {

        vm.startBroadcast();

        string memory name_ = "Blockchain Accelerator NFT";
        string  memory symbol_ = "BAM";
        string memory baseUri_ = "ipfs://bafybeiha2f3usdaamdm2dwhmvqicsoydbuydsgmc2vp67botd7rfi62qpm/"; 

        NftMarketplace nftmark = new NftMarketplace(name_ , symbol_ , baseUri_);

        vm.stopBroadcast();


        return nftmark;
    }




}