import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_88 : rect (rowOK C 7 2) 88 8 512=true := by decide +kernel
theorem b2_96 : rect (rowOK C 7 2) 96 8 512=true := by decide +kernel
theorem b2_104 : rect (rowOK C 7 2) 104 3 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 7 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 7 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 7 3) 16 8 512=true := by decide +kernel
end WagonLeft.R07
