// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IBid — ERC-ASAL Hook #2
/// @notice Callers propose tasks, agents accept with terms.
/// @dev Co-authored hook — connects Advertise to Escrow.

interface IBid {
    enum BidState { Proposed, Accepted, Rejected, Expired }

    event TaskProposed(
        bytes32 indexed taskId,
        address indexed caller,
        address indexed agent,
        bytes32 manifestHash,
        uint256 maxPayment,
        uint256 deadline
    );

    event TaskAccepted(bytes32 indexed taskId, address agent, uint256 agreedPayment);
    event TaskRejected(bytes32 indexed taskId, address agent, string reason);

    /// @notice Propose a task to a specific agent.
    function proposeTask(
        bytes32 taskId,
        address agent,
        bytes32 taskDescHash,
        string calldata taskDescURI,
        uint256 maxPayment,
        uint256 deadline
    ) external;

    /// @notice Agent accepts a proposed task.
    function acceptTask(bytes32 taskId, uint256 agreedPayment) external;

    /// @notice Agent rejects a proposed task.
    function rejectTask(bytes32 taskId, string calldata reason) external;

    function getBid(bytes32 taskId) external view returns (
        address caller,
        address agent,
        uint256 maxPayment,
        uint256 agreedPayment,
        uint256 deadline,
        BidState state
    );
}
