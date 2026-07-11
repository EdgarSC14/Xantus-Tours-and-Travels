import { expect } from "chai";
import { ethers } from "hardhat";

describe("BookingPayments", function () {
  async function deployFixture() {
    const [owner, customer] = await ethers.getSigners();
    const factory = await ethers.getContractFactory("BookingPayments");
    const payments = await factory.deploy(owner.address);
    const bookingId = ethers.id("booking-1");

    return { payments, owner, customer, bookingId };
  }

  it("stores a paid booking", async function () {
    const { payments, customer, bookingId } = await deployFixture();

    await expect(payments.connect(customer).payBooking(bookingId, { value: ethers.parseEther("1") }))
      .to.emit(payments, "BookingPaid")
      .withArgs(bookingId, customer.address, ethers.parseEther("1"));

    const payment = await payments.getBookingPayment(bookingId);
    expect(payment.bookingId).to.equal(bookingId);
    expect(payment.customer).to.equal(customer.address);
    expect(payment.amount).to.equal(ethers.parseEther("1"));
    expect(payment.status).to.equal(1);
  });

  it("rejects duplicate payments", async function () {
    const { payments, customer, bookingId } = await deployFixture();

    await payments.connect(customer).payBooking(bookingId, { value: ethers.parseEther("1") });

    await expect(payments.connect(customer).payBooking(bookingId, { value: ethers.parseEther("1") })).to.be.revertedWithCustomError(
      payments,
      "BookingAlreadyPaid"
    );
  });

  it("lets the owner refund paid bookings", async function () {
    const { payments, owner, customer, bookingId } = await deployFixture();

    await payments.connect(customer).payBooking(bookingId, { value: ethers.parseEther("1") });

    await expect(payments.connect(owner).refundBooking(bookingId))
      .to.emit(payments, "BookingRefunded")
      .withArgs(bookingId, customer.address, ethers.parseEther("1"));

    const payment = await payments.getBookingPayment(bookingId);
    expect(payment.status).to.equal(2);
  });
});
