import { expect } from "chai";
import { ethers } from "hardhat";

describe("TipJar", function () {
  async function deployFixture() {
    const [tourist, provider] = await ethers.getSigners();
    const factory = await ethers.getContractFactory("TipJar");
    const tipJar = await factory.deploy();
    const ref = ethers.id("order-1");

    return { tipJar, tourist, provider, ref };
  }

  it("forwards the full tip to the provider and emits an event", async function () {
    const { tipJar, tourist, provider, ref } = await deployFixture();
    const amount = ethers.parseEther("0.01");

    await expect(tipJar.connect(tourist).tipProvider(ref, provider.address, { value: amount }))
      .to.emit(tipJar, "TipSent")
      .withArgs(ref, tourist.address, provider.address, amount);

    await expect(tipJar.connect(tourist).tipProvider(ref, provider.address, { value: amount })).to.changeEtherBalance(
      provider,
      amount
    );
  });

  it("rejects zero-value tips", async function () {
    const { tipJar, tourist, provider, ref } = await deployFixture();

    await expect(tipJar.connect(tourist).tipProvider(ref, provider.address, { value: 0 })).to.be.revertedWithCustomError(
      tipJar,
      "EmptyTip"
    );
  });

  it("rejects the zero address as provider", async function () {
    const { tipJar, tourist, ref } = await deployFixture();

    await expect(
      tipJar.connect(tourist).tipProvider(ref, ethers.ZeroAddress, { value: ethers.parseEther("0.01") })
    ).to.be.revertedWithCustomError(tipJar, "InvalidProvider");
  });
});
