// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract NFTCollection {

    uint256 public tokenCounter;
    string private collectionName;
    string private symbol;
    string private baseTokenURI;
    address private owner;
    uint256 public maxSupplyLimits;
    uint256 public mintingCosts;

    mapping(uint256 tokenID => address owners) public tokenIDToAddresses;
    mapping(uint256 tokenID => address approvedAddresses) public tokenIDToApprovedAddresses;
    mapping(address => mapping(address => bool)) public operatorApprovals;
    // Mapping to efficiently track how many tokens each address owns (required by ERC-721).
    mapping(address => uint256) public balances;

    constructor (string memory _name, 
                string memory _symbol, 
                string memory _baseTokenURI, 
                uint256 _maxSupplyLimits, 
                uint256 _mintingCosts) 
    {
        require(bytes(_name).length > 0, "Collection name cannot be empty");
        require(bytes(_symbol).length > 0, "Symbol cannot be empty");
        require(_maxSupplyLimits > 0, "Max supply must be greater than 0");
        require(_maxSupplyLimits <= 10000, "Max supply too large");
        owner = msg.sender;
        collectionName = _name;
        symbol = _symbol;
        baseTokenURI = _baseTokenURI;
        maxSupplyLimits = _maxSupplyLimits;
        mintingCosts = _mintingCosts;
    }

    modifier onlyOwner () {
        require(owner == msg.sender, "Only owner can call withdraw");
        _;
    }

    event Transfer (address indexed from, address indexed to, uint256 tokenID);
    event Approval (address indexed from, address indexed to, uint256 tokenId);
    event ApprovalForAll (address indexed from, address indexed to, bool approved);

    function mint() public payable {
    require(msg.value == mintingCosts, "Incorrect payment amount");
    require(tokenCounter < maxSupplyLimits, "Max supply reached");
    require(balances[msg.sender] < 5, "Mint limit per address exceeded");
    
    tokenCounter += 1;
    uint256 newTokenId = tokenCounter;
    tokenIDToAddresses[newTokenId] = msg.sender;
    balances[msg.sender] += 1;

    // Emit Transfer event here when you add events
    emit Transfer (address(0), msg.sender, newTokenId);
}

    function balanceOf(address _user) public view returns (uint256) {
        return balances[_user];
    }

    function transferFrom (address _owner, address _recipient, uint256 _tokenId) public {
        require(_isApprovedOrOwner(msg.sender, _tokenId), "Not approved or owner");
        require(_recipient != address(0), "You cannot transfer to the zero address");
 
        tokenIDToApprovedAddresses[_tokenId] = address(0);

        balances[_owner] -= 1;
        balances[_recipient] += 1;

        tokenIDToAddresses[_tokenId] = _recipient;

        emit Transfer (_owner, _recipient, _tokenId);
    }

    function approve(address spender, uint256 tokenId) public {
    address _owner = tokenIDToAddresses[tokenId];
    require(msg.sender == _owner || operatorApprovals[_owner][msg.sender], "Not owner or approved operator");
    // ... rest of approval logic
    tokenIDToApprovedAddresses[tokenId] = spender;

    emit Approval(msg.sender, spender, tokenId);

}

    function _isApprovedOrOwner(address spender, uint256 tokenId) internal view returns (bool) {
    address _owner = tokenIDToAddresses[tokenId];
    return (spender == _owner || 
            tokenIDToApprovedAddresses[tokenId] == spender || 
            operatorApprovals[_owner][spender]);
    }

    function isApprovedForAll(address _owner, address _operator) public view returns (bool) {
        return operatorApprovals[_owner][_operator];
    }

    function setApprovalForAll(address operator, bool approved) public {
    require(operator != msg.sender, "Cannot approve yourself");
    operatorApprovals[msg.sender][operator] = approved;

    emit ApprovalForAll(msg.sender, operator, approved);
    }

    function tokenURI(uint256 tokenId) public view returns (string memory) {
    require(tokenIDToAddresses[tokenId] != address(0), "Token does not exist");
    return string(abi.encodePacked(baseTokenURI, tokenId));
    }

    function ownerOf(uint256 _tokenId) public view returns (address) {
    address _owner = tokenIDToAddresses[_tokenId];
    require(_owner != address(0), "Token does not exist");
    return _owner;
    }

    function withdraw () public onlyOwner {
        require(address(this).balance > 4, "You can only withdraw if your balance is more than 4 Wei");
        payable(owner).transfer(address(this).balance);
    }

