// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MyNFT
 * @dev Contract ERC-721 cho việc mint NFT với tokenURI
 * @notice Contract này cho phép mint NFT với metadata được lưu trên IPFS
 */
contract MyNFT is ERC721, ERC721URIStorage, Ownable {
    // Biến đếm để track tokenId hiện tại
    uint256 private _tokenIdCounter;

    // Event được emit khi mint NFT thành công
    event NFTMinted(address indexed minter, uint256 indexed tokenId, string tokenURI);

    /**
     * @dev Constructor khởi tạo NFT collection
     */
    constructor() ERC721("MyNFT", "MNFT") Ownable(msg.sender) {
        _tokenIdCounter = 0;
    }

    /**
     * @dev Mint một NFT mới với tokenURI được cung cấp
     * @param tokenURI URI của metadata (thường là IPFS CID)
     * @return tokenId của NFT vừa được mint
     * @notice Hàm này có thể được gọi bởi bất kỳ ai để mint NFT
     */
    function mint(string memory tokenURI) public returns (uint256) {
        // Tăng counter để có tokenId mới
        uint256 tokenId = _tokenIdCounter;
        _tokenIdCounter++;

        // Mint NFT cho người gọi hàm
        _safeMint(msg.sender, tokenId);
        
        // Set URI cho token
        _setTokenURI(tokenId, tokenURI);

        // Emit event
        emit NFTMinted(msg.sender, tokenId, tokenURI);

        return tokenId;
    }

    /**
     * @dev Lấy tổng số NFT đã được mint
     * @return Số lượng NFT đã mint
     */
    function getTotalSupply() public view returns (uint256) {
        return _tokenIdCounter;
    }

    /**
     * @dev Lấy tất cả tokenId mà một address sở hữu
     * @param owner Địa chỉ cần kiểm tra
     * @return Array chứa các tokenId
     */
    function getTokensByOwner(address owner) public view returns (uint256[] memory) {
        uint256 tokenCount = balanceOf(owner);
        uint256[] memory tokenIds = new uint256[](tokenCount);
        uint256 index = 0;

        for (uint256 i = 0; i < _tokenIdCounter; i++) {
            if (_ownerOf(i) == owner) {
                tokenIds[index] = i;
                index++;
            }
        }

        return tokenIds;
    }

    /**
     * @dev Lấy tất cả NFT đã được mint (tokenId và tokenURI)
     * @return Arrays chứa tokenIds và tokenURIs
     */
    function getAllNFTs() public view returns (uint256[] memory, string[] memory) {
        uint256[] memory tokenIds = new uint256[](_tokenIdCounter);
        string[] memory tokenURIs = new string[](_tokenIdCounter);

        for (uint256 i = 0; i < _tokenIdCounter; i++) {
            tokenIds[i] = i;
            tokenURIs[i] = tokenURI(i);
        }

        return (tokenIds, tokenURIs);
    }

    // Override functions cần thiết
    function tokenURI(uint256 tokenId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (string memory)
    {
        return super.tokenURI(tokenId);
    }

    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
