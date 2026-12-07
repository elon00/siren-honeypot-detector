import LeanVerify.Correctness
namespace LeanVerify
def siren_honeypot_detectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (siren_honeypot_detectorMint siren_honeypot_detectorInit 2 (2 * siren_honeypot_detectorUnitCostWei)).isSome = true := by decide
example : siren_honeypot_detectorMint { siren_honeypot_detectorInit with locked := 2 } 1 siren_honeypot_detectorUnitCostWei = none := by decide
example : siren_honeypot_detectorAcceptOwner siren_honeypot_detectorInit 0 = none := by decide
end LeanVerify
