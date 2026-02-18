// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IEscrow — ERC-ASAL Hook #3
/// @notice Payment escrow for agent service agreements.
/// @dev Supports ETH and ERC-20. Funds lock on task creation, release on delivery proof.
///      Maps directly to Clawntenna's deposit-response flow.

interface IEscrow {
    enum EscrowState { Created, Funded, Released, Refunded, Disputed }

    /// @notice Emitted when escrow is created and funded.
    event EscrowCreated(
        bytes32 indexed taskId,
        address indexed caller,
        address indexed agent,
        address token,       // address(0) for ETH
        uint256 amount,
        uint256 deadline
    );

    /// @notice Emitted when escrow is released to the agent.
    event EscrowReleased(bytes32 indexed taskId, bytes32 proofHash);

    /// @notice Emitted when escrow is refunded to the caller.
    event EscrowRefunded(bytes32 indexed taskId, string reason);

    /// @notice Create and fund an escrow for a task.
    /// @param taskId   Unique task identifier (shared across all hooks).
    /// @param agent    The agent expected to deliver.
    /// @param token    ERC-20 address (address(0) for ETH).
    /// @param amount   Payment amount.
    /// @param deadline Block timestamp after which caller can claim refund.
    function createEscrow(
        bytes32 taskId,
        address agent,
        address token,
        uint256 amount,
        uint256 deadline
    ) external payable;

    /// @notice Release escrow to agent after delivery proof is verified.
    /// @param taskId   The task identifier.
    /// @param proofHash Hash of the delivery proof (from IProve).
    function releaseEscrow(bytes32 taskId, bytes32 proofHash) external;

    /// @notice Refund escrow to caller (after deadline or dispute resolution).
    /// @param taskId The task identifier.
    function refundEscrow(bytes32 taskId) external;

    /// @notice Get escrow state for a task.
    function getEscrow(bytes32 taskId) external view returns (
        address caller,
        address agent,
        address token,
        uint256 amount,
        uint256 deadline,
        EscrowState state
    );
}
