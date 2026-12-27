# ERC-721 NFT Collection: From Smart Contract to Testnet

An introductory ERC-721 project covering the full lifecycle of an NFT collection: writing the contract, hosting metadata on IPFS, deploying with a Foundry script, verifying the source on Etherscan and minting on Sepolia.

![Solidity](https://img.shields.io/badge/Solidity-%5E0.8.24-363636?logo=solidity)
![Foundry](https://img.shields.io/badge/Built%20with-Foundry-orange)
![OpenZeppelin](https://img.shields.io/badge/OpenZeppelin-v5.7.0-4E5EE4?logo=openzeppelin)
![Network](https://img.shields.io/badge/Network-Sepolia-blue)

| Bronze Guardian #0 | Golden Guardian #1 |
| :---: | :---: |
| <img src="assets/guardian-0.jpg" width="240" alt="Bronze Guardian #0"> | <img src="assets/guardian-1.jpg" width="240" alt="Golden Guardian #1"> |

## Live deployment

| | |
| --- | --- |
| **Network** | Ethereum Sepolia (testnet) |
| **Contract** | [`0x52B0bd71842623e4da6eF2C7a9948781be7374a7`](https://sepolia.etherscan.io/address/0x52B0bd71842623e4da6eF2C7a9948781be7374a7#code) (verified) |
| **Token** | Blockchain Accelerator NFT (`BAM`) |
| **Minted** | 2 tokens |

> The deployed version predates the custom `NftMinted` event found in this repository. It emits the standard ERC-721 `Transfer` event on every mint.

## Features

- ERC-721 token built on OpenZeppelin Contracts.
- Owner-only minting through `Ownable`.
- Supply capped at 100 tokens, with sequential token IDs.
- Safe minting with `_safeMint`, updating state before the external call.
- Metadata and images stored on IPFS, resolved as `<baseUri><tokenId>.json`.
- Indexed `NftMinted` event for off-chain tracking.

## Tech stack

Solidity · Foundry (Forge, Cast) · OpenZeppelin Contracts · IPFS (Pinata) · Etherscan

## Project structure

```text
src/NftMarketplace.sol         ERC-721 contract
src/Uris/                      Token metadata (JSON)
script/NftMarketplace.s.sol    Deployment script
broadcast/                     Deployment records
```

## Getting started

Requires [Foundry](https://book.getfoundry.sh/getting-started/installation).

```shell
git clone --recurse-submodules https://github.com/zzmillann/ERC721-NftCollection.git
cd ERC721-NftCollection
forge build
```

### Configuration

Create a `.env` file in the project root:

```shell
ETH_SEPOLIA_ALCHEMY=<your Sepolia RPC URL>
ETHERSCAN_API_KEY=<your Etherscan API key>
```

Import the deployer key into Foundry's encrypted keystore, so it is never stored in plain text:

```shell
cast wallet import sepolia-dev --interactive
```

### Deploy and verify

```shell
forge script script/NftMarketplace.s.sol --rpc-url sepolia --account sepolia-dev --broadcast --verify
```

If the transaction runs out of gas, let the node estimate it by adding `--skip-simulation --gas-estimate-multiplier 105`.

### Mint and query

```shell
# Mint a token (contract owner only)
cast send <CONTRACT> "mint(address)" <RECIPIENT> --rpc-url sepolia --account sepolia-dev

# Read the metadata URI of token 0
cast call <CONTRACT> "tokenURI(uint256)(string)" 0 --rpc-url sepolia
```

## What I learned

- How the ERC-721 standard handles ownership, minting and metadata.
- The difference between a file CID and a folder CID on IPFS, and how it affects `tokenURI`.
- Why a deployed contract is immutable, and what that means for its metadata.
- Scripted deployments, encrypted key management and source verification with Foundry.

## Next steps

- [ ] Add unit tests for access control, supply cap and `tokenURI`.
- [ ] Rename the supply cap to `MAX_SUPPLY` and expose the minted count as `totalSupply()`.
- [ ] Publish metadata for the full collection.

## Disclaimer

Educational project deployed on a testnet. It has not been audited and is not intended for production use.

## Author

**Alejandro Millán** · [@zzmillann](https://github.com/zzmillann)
