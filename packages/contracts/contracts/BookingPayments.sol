// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Pausable} from "@openzeppelin/contracts/utils/Pausable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract BookingPayments is Ownable, Pausable, ReentrancyGuard {
    enum PaymentStatus {
        None,
        Paid,
        Refunded
    }

    struct BookingPayment {
        bytes32 bookingId;
        address customer;
        uint256 amount;
        PaymentStatus status;
        uint256 createdAt;
    }

    mapping(bytes32 bookingId => BookingPayment payment) private bookingPayments;

    event BookingPaid(bytes32 indexed bookingId, address indexed customer, uint256 amount);
    event BookingRefunded(bytes32 indexed bookingId, address indexed customer, uint256 amount);

    error EmptyBookingId();
    error EmptyPayment();
    error BookingAlreadyPaid();
    error BookingNotPaid();
    error RefundFailed();

    constructor(address initialOwner) Ownable(initialOwner) {}

    function payBooking(bytes32 bookingId) external payable nonReentrant whenNotPaused {
        if (bookingId == bytes32(0)) revert EmptyBookingId();
        if (msg.value == 0) revert EmptyPayment();
        if (bookingPayments[bookingId].status != PaymentStatus.None) revert BookingAlreadyPaid();

        bookingPayments[bookingId] = BookingPayment({
            bookingId: bookingId,
            customer: msg.sender,
            amount: msg.value,
            status: PaymentStatus.Paid,
            createdAt: block.timestamp
        });

        emit BookingPaid(bookingId, msg.sender, msg.value);
    }

    function refundBooking(bytes32 bookingId) external onlyOwner nonReentrant {
        BookingPayment storage payment = bookingPayments[bookingId];
        if (payment.status != PaymentStatus.Paid) revert BookingNotPaid();

        payment.status = PaymentStatus.Refunded;
        uint256 amount = payment.amount;
        address customer = payment.customer;

        (bool success,) = customer.call{value: amount}("");
        if (!success) revert RefundFailed();

        emit BookingRefunded(bookingId, customer, amount);
    }

    function getBookingPayment(bytes32 bookingId) external view returns (BookingPayment memory) {
        return bookingPayments[bookingId];
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }
}
