pragma solidity ^0.8.0;

import "./Base.sol";

interface IStore {
    function load(uint256 id) external;
}

contract BookStore is Base, IStore {
    struct Book { uint256 id; }
    enum Status { Unknown, Ready }
    event Loaded(uint256 id);
    error Missing(uint256 id);
    uint256 public total;

    modifier onlyOwner() { _; }

    function load(uint256 id) external onlyOwner {
        helper(id);
        emit Loaded(id);
    }

    function helper(uint256 id) internal {}
}

library Maths {
    function add(uint256 a) internal {}
}
