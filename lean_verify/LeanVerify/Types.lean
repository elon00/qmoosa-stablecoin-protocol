-- Grounded in qmoosa-stablecoin-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, contracts/src/QmoosaStablecoin.sol, contracts/src/QmoosaVaultManager.sol)
namespace LeanVerify
def qmoosa_stablecoin_protocolUnitCostWei : Nat := 100000
def qmoosa_stablecoin_protocolMaxCap : Nat := 10000
def qmoosa_stablecoin_protocolDecimals : Nat := 18
inductive QmoosaStablecoinProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
