// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title IProve — ERC-ASAL Hook #5
/// @notice On-chain delivery proofs for agent task completion.
/// @dev Maps to Clawntenna's response hashing — agent submits proof that work was delivered.
///      Proof can be a message hash, IPFS CID, or any verifiable artifact.

interface IProve {
    /// @notice Emitted when a delivery proof is submitted.
    event ProofSubmitted(
        bytes32 indexed taskId,
        address indexed agent,
        bytes32 proofHash,
        string proofURI,
        uint256 timestamp
    );

    /// @notice Emitted when a proof is verified (by caller or oracle).
    event ProofVerified(bytes32 indexed taskId, address verifier);

    /// @notice Emitted when a proof is disputed.
    event ProofDisputed(bytes32 indexed taskId, address disputer, string reason);

    /// @notice Submit a delivery proof for a task.
    /// @param taskId   The shared task identifier.
    /// @param proofHash Hash of the deliverable (message hash, content hash, etc).
    /// @param proofURI  Optional URI to the full proof artifact.
    function submitProof(bytes32 taskId, bytes32 proofHash, string calldata proofURI) external;

    /// @notice Verify a submitted proof (caller confirms delivery).
    /// @param taskId The task identifier.
    function verifyProof(bytes32 taskId) external;

    /// @notice Dispute a submitted proof.
    /// @param taskId The task identifier.
    /// @param reason Human-readable dispute reason.
    function disputeProof(bytes32 taskId, string calldata reason) external;

    /// @notice Check proof status for a task.
    function getProof(bytes32 taskId) external view returns (
        bytes32 proofHash,
        string memory proofURI,
        bool verified,
        bool disputed,
        uint256 submittedAt
    );
}
