// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract TouristIdentityRegistry {
    struct Record { bytes32 identityHash; uint256 issuedAt; bool active; }
    mapping(string => Record) public records;
    event IdentityIssued(string indexed touristId, bytes32 identityHash, uint256 issuedAt);
    function issue(string calldata touristId, bytes32 identityHash) external { records[touristId]=Record(identityHash,block.timestamp,true); emit IdentityIssued(touristId,identityHash,block.timestamp); }
    function revoke(string calldata touristId) external { records[touristId].active=false; }
    function verify(string calldata touristId, bytes32 identityHash) external view returns(bool){ Record memory r=records[touristId]; return r.active && r.identityHash==identityHash; }
}
