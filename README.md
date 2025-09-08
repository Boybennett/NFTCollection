NFT Collection Smart Contract
A simple ERC-721 compliant NFT collection smart contract built with Solidity. This contract allows for minting unique non-fungible tokens with customizable metadata and ownership management.

Features
ERC-721 Compliance: Fully implements the ERC-721 standard for non-fungible tokens
Minting with Payment: Users can mint NFTs by paying a specified cost in Wei
Supply Limits: Configurable maximum supply to control scarcity
Per-Address Limits: Prevents users from minting more than 5 tokens per address
Metadata Support: Each token has a unique URI for metadata storage
Approval System: Supports both individual token approvals and operator approvals
Owner Controls: Contract owner can withdraw collected funds
Transfer Functionality: Standard token transfer capabilities
Contract Details
Constructor Parameters
_name: The collection name (e.g., "My NFT Collection")
_symbol: The collection symbol (e.g., "MNC")
_baseTokenURI: Base URI for token metadata
_maxSupplyLimits: Maximum number of tokens that can be minted
_mintingCosts: Cost in Wei to mint each token
Key Functions
Public Functions
mint(): Mint a new NFT (requires payment)
balanceOf(address): Get number of tokens owned by an address
ownerOf(uint256): Get the owner of a specific token
transferFrom(address, address, uint256): Transfer a token between addresses
approve(address, uint256): Approve an address to transfer a specific token
setApprovalForAll(address, bool): Approve/revoke operator permissions
isApprovedForAll(address, address): Check operator approval status
tokenURI(uint256): Get metadata URI for a token
Owner-Only Functions
withdraw(): Withdraw contract balance (requires minimum 4 Wei balance)
Usage
Deployment
Deploy the contract with your desired parameters:

solidity
constructor(
    "My NFT Collection",     // Collection name
    "MNC",                   // Symbol
    "https://api.example.com/metadata/", // Base URI
    10000,                   // Max supply
    2                        // Minting cost in Wei
)
Minting
Users can mint NFTs by calling the mint() function with the exact minting cost:

solidity
// Mint with 2 Wei payment
contract.mint{value: 2}();
Transferring
Transfer tokens using the standard ERC-721 interface:

solidity
// Transfer token ID 1 from owner to recipient
contract.transferFrom(ownerAddress, recipientAddress, 1);
Security Features
Input validation for all parameters
Access control for owner-only functions
Protection against transfers to zero address
Minting limits per address
Supply cap enforcement
Proper event emissions for transparency
Events
Transfer(address indexed from, address indexed to, uint256 tokenId)
Approval(address indexed owner, address indexed approved, uint256 tokenId)
ApprovalForAll(address indexed owner, address indexed operator, bool approved)
Requirements
Solidity ^0.8.30
EVM-compatible blockchain
Testing
This contract can be tested on testnets like Sepolia or Goerli before mainnet deployment. Use platforms like OpenSea's testnet to verify NFT functionality and marketplace integration.

License
This project is licensed under the MIT License.

Disclaimer
This contract is for educational purposes. Ensure thorough testing and auditing before using in production environments.

