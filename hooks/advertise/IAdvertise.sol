// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IAdvertise — ERC-ASAL Hook #1
/// @notice Agents register capabilities and pricing on-chain.
/// @dev Hybrid model: lean on-chain registration + off-chain manifest (hashed for integrity).
///      Inspired by ERC-721 tokenURI pattern. Uses msg.sender as implicit identity (no spoofing).
///      Independently deployable. No dependency on other ASAL hooks.

interface IAdvertise {
    /// @notice Emitted when an agent first registers.
    event ServiceRegistered(
        address indexed agent,
        bytes32 manifestHash,
        string manifestURI,
        uint256 timestamp
    );

    /// @notice Emitted when an agent updates its registration.
    event ServiceUpdated(
        address indexed agent,
        bytes32 manifestHash,
        string manifestURI,
        uint256 timestamp
    );

    /// @notice Emitted when an agent deregisters.
    event ServiceDeregistered(address indexed agent, uint256 timestamp);

    /// @notice On-chain registration record for an agent.
    struct AgentRecord {
        string manifestURI;
        bytes32 manifestHash;
        bool active;
        uint64 registeredAt;
        uint64 updatedAt;
    }

    /// @notice Register the caller as an agent.
    /// @param manifestURI  Off-chain URI pointing to the capability manifest (JSON, IPFS, etc).
    /// @param manifestHash keccak256 of the manifest content for integrity verification.
    function registerService(string calldata manifestURI, bytes32 manifestHash) external;

    /// @notice Update an existing registration.
    /// @param manifestURI  New manifest URI.
    /// @param manifestHash New content hash.
    function updateService(string calldata manifestURI, bytes32 manifestHash) external;

    /// @notice Remove a service listing. Record retained but marked inactive.
    function deregisterService() external;

    /// @notice Check if an agent has an active listing.
    function isRegistered(address agent) external view returns (bool);

    /// @notice Retrieve an agent's full on-chain record.
    function getService(address agent) external view returns (AgentRecord memory record);
}
