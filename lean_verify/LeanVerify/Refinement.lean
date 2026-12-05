import LeanVerify.Correctness
namespace LeanVerify
def genpack_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genpack_lensMint genpack_lensInit 2 (2 * genpack_lensUnitCostWei)).isSome = true := by decide
example : genpack_lensMint { genpack_lensInit with locked := 2 } 1 genpack_lensUnitCostWei = none := by decide
example : genpack_lensAcceptOwner genpack_lensInit 0 = none := by decide
end LeanVerify
