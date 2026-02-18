// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IExecute — ERC-ASAL Hook #4
/// @notice Task execution tracking — agent signals start/completion.
/// @dev SentientJ's domain — x402 execution flow maps here.
///      Placeholder interface for SentientJ to flesh out.

interface IExecute {
    enum ExecutionState { Pending, InProgress, Completed, Failed }

    event ExecutionStarted(bytes32 indexed taskId, address indexed agent, uint256 timestamp);
    event ExecutionCompleted(bytes32 indexed taskId, address indexed agent, uint256 timestamp);
    event ExecutionFailed(bytes32 indexed taskId, address indexed agent, string reason);

    /// @notice Signal that execution has started.
    function startExecution(bytes32 taskId) external;

    /// @notice Signal that execution is complete (proof submission follows via IProve).
    function completeExecution(bytes32 taskId) external;

    /// @notice Signal execution failure.
    function failExecution(bytes32 taskId, string calldata reason) external;

    function getExecution(bytes32 taskId) external view returns (
        address agent,
        ExecutionState state,
        uint256 startedAt,
        uint256 completedAt
    );
}
