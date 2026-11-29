import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_96 : rect (rowOK C 1 2) 96 8 512=true := by decide +kernel
theorem b2_104 : rect (rowOK C 1 2) 104 3 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 1 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 1 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 1 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 1 3) 24 8 512=true := by decide +kernel
end WagonLeft.R01
