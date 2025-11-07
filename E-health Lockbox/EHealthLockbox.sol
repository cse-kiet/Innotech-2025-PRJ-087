// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EHealthLockbox {
    struct Record {
        string ipfsHash;       // Encrypted file stored on IPFS
        uint timestamp;        // When uploaded
    }

    struct Access {
        uint validUntil;       // Access expiry time (in seconds)
        bool granted;
    }

    address public patient;                  // Owner of records
    mapping(address => Access) public accessList;  // Who has access
    Record[] public records;                 // All uploaded records

    constructor() {
        patient = msg.sender; // The deployer is the patient
    }

    // Upload a new medical record
    function uploadRecord(string memory _ipfsHash) public onlyPatient {
        records.push(Record(_ipfsHash, block.timestamp));
    }

    // Grant temporary access to a doctor
    function grantAccess(address _doctor, uint _durationInMinutes) public onlyPatient {
        accessList[_doctor] = Access({
            validUntil: block.timestamp + (_durationInMinutes * 1 minutes),
            granted: true
        });
    }

    // Revoke doctor access manually
    function revokeAccess(address _doctor) public onlyPatient {
        accessList[_doctor].granted = false;
    }

    // Doctor checks if access is valid
    function canAccess(address _doctor) public view returns (bool) {
        Access memory a = accessList[_doctor];
        return a.granted && block.timestamp <= a.validUntil;
    }

    // Patient modifier
    modifier onlyPatient() {
        require(msg.sender == patient, "Not authorized");
        _;
    }

    // Get all records (only for authorized doctors or patient)
    function getRecords() public view returns (Record[] memory) {
        require(
            msg.sender == patient || canAccess(msg.sender),
            "Access denied or expired"
        );
        return records;
    }
}
