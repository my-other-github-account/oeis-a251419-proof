import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_664 : rect (rowOK C 9 4) 664 8 512=true := by decide +kernel
theorem b4_672 : rect (rowOK C 9 4) 672 8 512=true := by decide +kernel
theorem b4_680 : rect (rowOK C 9 4) 680 8 512=true := by decide +kernel
theorem b4_688 : rect (rowOK C 9 4) 688 8 512=true := by decide +kernel
theorem b4_696 : rect (rowOK C 9 4) 696 8 512=true := by decide +kernel
theorem b4_704 : rect (rowOK C 9 4) 704 8 512=true := by decide +kernel
end WagonLeft.R09
