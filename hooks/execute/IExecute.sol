// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IExecute — ERC-ASAL Hook #4
/// @notice Task execution tracking with proof hash output for IProve composability.
/// @dev The bytes32 proofHash returned on completion creates a natural bridge to IProve
///      without coupling the contracts. Callers don't need to know about IProve to get
///      the hash — they just read it from the ExecutionCompleted event.
///      Independently deployable. Composes via shared taskId and events.

interface IExecute {
    enum ExecutionState { None, InProgress, Completed, Failed }

    /// @param proofHash Optional proof hash bridging to IProve (zero if not applicable).
    event ExecutionStarted(
        bytes32 indexed taskId,
        address indexed agent,
        address indexed caller,
        bytes calldata input,
        uint256 timestamp
    );

    event ExecutionCompleted(
        bytes32 indexed taskId,
        address indexed agent,
        bytes32 proofHash,
        uint256 timestamp
    );

    event ExecutionFailed(
        bytes32 indexed taskId,
        address indexed agent,
        string reason,
        uint256 timestamp
    );

    /// @notice Execution record for a task.
    struct Execution {
        address agent;
        address caller;
        ExecutionState state;
        bytes32 proofHash;
        uint64 startedAt;
        uint64 completedAt;
    }

    /// @notice Begin execution of a task. Agent calls this to signal work has started.
    /// @param taskId The shared task identifier (generated per agreed ASAL strategy).
    /// @param input  Arbitrary encoded input data for the task.
    function startExecution(bytes32 taskId, bytes calldata input) external;

    /// @notice Signal successful completion with a proof hash.
    /// @param taskId    The task being completed.
    /// @param proofHash Hash of the delivery proof (maps to IProve for validation).
    /// @return proofHash The same proof hash, for caller convenience.
    function completeExecution(bytes32 taskId, bytes32 proofHash) external returns (bytes32);

    /// @notice Signal execution failure with a reason.
    /// @param taskId The task that failed.
    /// @param reason Human-readable failure reason.
    function failExecution(bytes32 taskId, string calldata reason) external;

    /// @notice Get the full execution record for a task.
    function getExecution(bytes32 taskId) external view returns (Execution memory);
}
