import LeanVerify.Correctness
namespace LeanVerify
def multirisk_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multirisk_gateMint multirisk_gateInit 2 (2 * multirisk_gateUnitCostWei)).isSome = true := by decide
example : multirisk_gateMint { multirisk_gateInit with locked := 2 } 1 multirisk_gateUnitCostWei = none := by decide
example : multirisk_gateAcceptOwner multirisk_gateInit 0 = none := by decide
end LeanVerify
