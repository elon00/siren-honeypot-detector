-- Grounded in siren-honeypot-detector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def siren_honeypot_detectorUnitCostWei : Nat := 100000
def siren_honeypot_detectorMaxCap : Nat := 10000
def siren_honeypot_detectorDecimals : Nat := 18
inductive SirenHoneypotDetectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
