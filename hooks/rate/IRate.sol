// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IRate — ERC-ASAL Hook #7
/// @notice Reputation signals from completed tasks.
/// @dev Combines explicit ratings with implicit signals (repeat-caller rate).
///      Uses EAS (Ethereum Attestation Service) for composable attestations.

interface IRate {
    event TaskRated(
        bytes32 indexed taskId,
        address indexed rater,
        address indexed rated,
        uint8 score,          // 1-5
        string comment
    );

    event RepeatCaller(
        address indexed caller,
        address indexed agent,
        uint256 taskCount     // nth task between this pair
    );

    /// @notice Rate a completed task (caller rates agent or vice versa).
    /// @param taskId The completed task identifier.
    /// @param score  Rating 1-5.
    /// @param comment Optional feedback.
    function rateTask(bytes32 taskId, uint8 score, string calldata comment) external;

    /// @notice Get aggregate reputation for an agent.
    function getReputation(address agent) external view returns (
        uint256 totalTasks,
        uint256 avgScore,        // scaled by 100 (e.g. 450 = 4.50)
        uint256 repeatCallerRate, // percentage scaled by 100
        uint256 uniqueCallers
    );
}
