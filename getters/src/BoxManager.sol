// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract ToyBoxManager {

    // A struct is like a mini-profile for each kid
    struct Kid {
        string name;
        string[] toys; // list of toys
        uint256 age;
    }

    // Mapping from a kid's address to their profile
    mapping(address => Kid) private kids;

    // Add a kid to the system
    function addKid(address _kidAddress, string memory _name, uint256 _age) public {
        kids[_kidAddress].name = _name;
        kids[_kidAddress].age = _age;
    }

    // Add a toy to a kid's collection
    function addToy(address _kidAddress, string memory _toyName) public {
        kids[_kidAddress].toys.push(_toyName);
    }

    // ===== Getter functions =====

    // Get the kid's name
    function getKidName(address _kidAddress) public view returns (string memory) {
        return kids[_kidAddress].name;
    }

    // Get the kid's age
    function getKidAge(address _kidAddress) public view returns (uint256) {
        return kids[_kidAddress].age;
    }

    // Get the list of toys for a kid
    function getKidToys(address _kidAddress) public view returns (string[] memory) {
        return kids[_kidAddress].toys;
    }

    // Get a specific toy by index
    function getToyByIndex(address _kidAddress, uint256 index) public view returns (string memory) {
        require(index < kids[_kidAddress].toys.length, "Toy index out of range");
        return kids[_kidAddress].toys[index];
    }
}
