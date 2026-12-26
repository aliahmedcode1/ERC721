// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AliNFT} from "../src/AliNFT.sol";

interface Vm {
    function prank(address) external;
    function expectRevert() external;
}

contract AliNFTTest {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    AliNFT nft;
    address sara = address(0x5A9A);
    string constant URI = "ipfs://ali-nft-0";

    function setUp() public {
        nft = new AliNFT();
    }

    function onERC721Received(address, address, uint256, bytes calldata) external pure returns (bytes4) {
        return this.onERC721Received.selector;
    }

    function testNameAndSymbol() public view {
        require(keccak256(bytes(nft.name())) == keccak256(bytes("Ali NFT")), "name");
        require(keccak256(bytes(nft.symbol())) == keccak256(bytes("ANFT")), "symbol");
    }

    function testMintGivesOwnerTokenZero() public {
        nft.mintNft(URI);
        require(nft.ownerOf(0) == address(this), "owner");
        require(nft.balanceOf(address(this)) == 1, "balance");
        require(nft.getTokenCounter() == 1, "counter");
    }

    function testTokenUriIsSaved() public {
        nft.mintNft(URI);
        require(keccak256(bytes(nft.tokenURI(0))) == keccak256(bytes(URI)), "uri");
    }

    function testSecondMintGetsTokenOne() public {
        nft.mintNft(URI);
        nft.mintNft("ipfs://ali-nft-1");
        require(nft.ownerOf(1) == address(this), "owner1");
        require(nft.balanceOf(address(this)) == 2, "balance2");
    }

    function testNonOwnerCannotMint() public {
        vm.prank(sara);
        vm.expectRevert();
        nft.mintNft(URI);
    }

    function testApproveAndTransferFrom() public {
        nft.mintNft(URI);
        nft.approve(sara, 0);
        vm.prank(sara);
        nft.transferFrom(address(this), sara, 0);
        require(nft.ownerOf(0) == sara, "new owner");
    }
}