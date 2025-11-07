// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
contract Charity {
    address public owner;
    address public charityAddress;
    constructor(address _charityAddress){
        owner=msg.sender;
        charityAddress=_charityAddress;
    }
    receive() external payable{
    }
    function tip() public payable{
        (bool s,)=owner.call{value:msg.value}("");
        require(s);
    }
    function donate() public payable{
        // (bool s,)=charityAddress.call{value:address(this).balance}("");
        // require(s);
        selfdestruct(payable(charityAddress));
    }
}