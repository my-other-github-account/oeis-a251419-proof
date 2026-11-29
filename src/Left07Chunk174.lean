import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_632 : rect (rowOK C 7 4) 632 8 512=true := by decide +kernel
theorem b4_640 : rect (rowOK C 7 4) 640 8 512=true := by decide +kernel
theorem b4_648 : rect (rowOK C 7 4) 648 8 512=true := by decide +kernel
theorem b4_656 : rect (rowOK C 7 4) 656 8 512=true := by decide +kernel
theorem b4_664 : rect (rowOK C 7 4) 664 8 512=true := by decide +kernel
theorem b4_672 : rect (rowOK C 7 4) 672 8 512=true := by decide +kernel
end WagonLeft.R07
