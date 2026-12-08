import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_stablecoin_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_stablecoin_protocolMint qmoosa_stablecoin_protocolInit 2 (2 * qmoosa_stablecoin_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_stablecoin_protocolMint { qmoosa_stablecoin_protocolInit with locked := 2 } 1 qmoosa_stablecoin_protocolUnitCostWei = none := by decide
example : qmoosa_stablecoin_protocolAcceptOwner qmoosa_stablecoin_protocolInit 0 = none := by decide
end LeanVerify
