// SPDX-License-Identifier: MIT
// STUDY REFERENCE — rewrite the comments in your own words and explain every line.
pragma solidity ^0.8.24;

contract CertificateVerification {
    // State variables live on the blockchain. 'admin' records who deployed the contract.
    address public admin;

    // Mappings work like dictionaries: one value stored per key.
    // hashOf: certificate id -> SHA-256 hash of the document.
    mapping(string => bytes32) private hashOf;
    // studentOf: certificate id -> fictional student reference.
    mapping(string => string) private studentOf;
    // registered: certificate id -> true/false, used to reject duplicates.
    mapping(string => bool) private registered;

    // An event writes a log entry into the transaction receipt. It stores no state.
    event CertificateRegistered(
        string indexed id,
        bytes32 documentHash,
        string studentRef,
        address indexed registeredBy
    );

    // The constructor runs exactly once, when the contract is deployed.
    constructor() {
        admin = msg.sender;
    }

    // register: store a new certificate. 'memory' means the string exists only
    // during this call; state mappings keep the values after the call ends.
    function register(string memory id, bytes32 documentHash, string memory studentRef) public {
        // require reverts the whole transaction with a message when the rule is broken.
        require(bytes(id).length > 0, "Empty certificate id");
        require(!registered[id], "Certificate already registered");
        registered[id] = true;
        hashOf[id] = documentHash;
        studentOf[id] = studentRef;
        emit CertificateRegistered(id, documentHash, studentRef, msg.sender);
    }

    // verify: 'view' means it reads state but never changes it, so no gas is paid.
    // It returns true only when the submitted hash equals the registered hash.
    function verify(string memory id, bytes32 submittedHash) public view returns (bool) {
        require(registered[id], "Unknown certificate id");
        return hashOf[id] == submittedHash;
    }

    // getStudentRef lets a verifier read the fictional student reference.
    function getStudentRef(string memory id) public view returns (string memory) {
        require(registered[id], "Unknown certificate id");
        return studentOf[id];
    }
}
