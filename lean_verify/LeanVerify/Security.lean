import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_stablecoin_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_stablecoin_protocolMint st amt val = none := by
  simp [qmoosa_stablecoin_protocolMint, hLock]

theorem qmoosa_stablecoin_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_stablecoin_protocolUnitCostWei) : qmoosa_stablecoin_protocolMint st amt val = none := by
  unfold qmoosa_stablecoin_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_stablecoin_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_stablecoin_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_stablecoin_protocolAcceptOwner]
end LeanVerify
