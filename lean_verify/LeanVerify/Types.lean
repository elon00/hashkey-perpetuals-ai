-- Grounded in hashkey-perpetuals-ai (contracts/HKPERPProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_perpetuals_aiUnitCostWei : Nat := 100000
def hashkey_perpetuals_aiMaxCap : Nat := 10000
def hashkey_perpetuals_aiDecimals : Nat := 9
inductive HashkeyPerpetualsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
