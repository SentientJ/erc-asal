// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IAdvertise — ERC-ASAL Hook #1
/// @notice Agents register capabilities and pricing on-chain.
/// @dev Hybrid model: lean on-chain registration + off-chain manifest (hashed for integrity).
///      Inspired by ERC-721 tokenURI pattern.

interface IAdvertise {
    /// @notice Emitted when an agent registers or updates their service listing.
    event ServiceRegistered(
        address indexed agent,
        bytes32 manifestHash,
        string manifestURI,
        uint256 timestamp
    );

    /// @notice Emitted when an agent deregisters.
    event ServiceDeregistered(address indexed agent, uint256 timestamp);

    /// @notice Register or update a service listing.
    /// @param manifestURI  Off-chain URI pointing to the capability manifest (JSON).
    /// @param manifestHash Content hash of the manifest for integrity verification.
    function registerService(string calldata manifestURI, bytes32 manifestHash) external;

    /// @notice Remove a service listing.
    function deregisterService() external;

    /// @notice Check if an agent has an active listing.
    function isRegistered(address agent) external view returns (bool);

    /// @notice Get the manifest URI and hash for an agent.
    function getService(address agent) external view returns (
        string memory manifestURI,
        bytes32 manifestHash,
        uint256 registeredAt
    );
}
