// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IRelease — ERC-ASAL Hook #6
/// @notice Coordinates escrow release after proof verification.
/// @dev Co-authored hook — bridges IProve and IEscrow.
///      Can be automated (proof verified → auto-release) or manual.

interface IRelease {
    event ReleaseTriggered(bytes32 indexed taskId, address triggeredBy, uint256 amount);
    event ReleaseDisputed(bytes32 indexed taskId, address disputer);

    /// @notice Trigger escrow release for a completed task.
    /// @dev Requires proof to be verified (via IProve) before release.
    function triggerRelease(bytes32 taskId) external;

    /// @notice Check if a task is eligible for release.
    function isReleasable(bytes32 taskId) external view returns (bool);
}
