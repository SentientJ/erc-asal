// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IDiscover — ERC-ASAL Hook #8 (Extension)
/// @notice Query interface over IAdvertise registry. Callers can find agents
///         without iterating the full registry themselves.
/// @dev Returns DiscoveredAgent structs so callers get enough context to filter
///      without extra getService() calls per result. Saves gas on the caller side.
///      Independently deployable. Reads from any IAdvertise-compatible registry.

interface IDiscover {
    /// @notice Lightweight agent record for discovery results.
    struct DiscoveredAgent {
        address agent;
        bytes32 manifestHash;
        uint64 registeredAt;
        bool active;
    }

    /// @notice Get all active agents. Paginated to avoid gas limits.
    /// @param offset Starting index.
    /// @param limit  Max results to return.
    /// @return agents Array of discovered agent records.
    /// @return total  Total number of registered agents (for pagination).
    function discoverAgents(uint256 offset, uint256 limit)
        external
        view
        returns (DiscoveredAgent[] memory agents, uint256 total);

    /// @notice Get the total number of registered agents.
    function agentCount() external view returns (uint256);
}
