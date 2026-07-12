// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/// @title TipJar
/// @notice Micropagos: propinas on-chain que van 100% a la wallet del guía o proveedor.
///         Cada propina queda registrada con un evento verificable en el explorador.
contract TipJar is ReentrancyGuard {
    event TipSent(bytes32 indexed ref, address indexed from, address indexed provider, uint256 amount);

    error EmptyTip();
    error InvalidProvider();
    error TipTransferFailed();

    /// @notice Envía una propina en el activo nativo directo al proveedor.
    /// @param ref Referencia opaca de la orden/experiencia (para trazabilidad off-chain).
    /// @param provider Wallet que recibe el 100% de la propina.
    function tipProvider(bytes32 ref, address payable provider) external payable nonReentrant {
        if (msg.value == 0) revert EmptyTip();
        if (provider == address(0)) revert InvalidProvider();

        (bool success,) = provider.call{value: msg.value}("");
        if (!success) revert TipTransferFailed();

        emit TipSent(ref, msg.sender, provider, msg.value);
    }
}
