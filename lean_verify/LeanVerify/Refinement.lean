import LeanVerify.Correctness
namespace LeanVerify
def wireInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireMint wireInit 2 (2 * wireUnitCostWei)).isSome = true := by decide
example : wireMint { wireInit with locked := 2 } 1 wireUnitCostWei = none := by decide
example : wireAcceptOwner wireInit 0 = none := by decide
end LeanVerify
