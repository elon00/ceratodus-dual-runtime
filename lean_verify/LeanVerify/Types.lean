-- Grounded in ceratodus-dual-runtime (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ceratodus_dual_runtimeUnitCostWei : Nat := 100000
def ceratodus_dual_runtimeMaxCap : Nat := 10000
def ceratodus_dual_runtimeDecimals : Nat := 18
inductive CeratodusDualRuntimeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
