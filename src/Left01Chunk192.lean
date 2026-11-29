import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_672 : rect (rowOK C 1 4) 672 8 512=true := by decide +kernel
theorem b4_680 : rect (rowOK C 1 4) 680 8 512=true := by decide +kernel
theorem b4_688 : rect (rowOK C 1 4) 688 8 512=true := by decide +kernel
theorem b4_696 : rect (rowOK C 1 4) 696 8 512=true := by decide +kernel
theorem b4_704 : rect (rowOK C 1 4) 704 8 512=true := by decide +kernel
theorem b4_712 : rect (rowOK C 1 4) 712 8 512=true := by decide +kernel
end WagonLeft.R01
