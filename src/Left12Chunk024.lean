import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_144 : rect (rowOK C 12 1) 144 8 512=true := by decide +kernel
theorem b1_152 : rect (rowOK C 12 1) 152 8 512=true := by decide +kernel
theorem b1_160 : rect (rowOK C 12 1) 160 8 512=true := by decide +kernel
theorem b1_168 : rect (rowOK C 12 1) 168 6 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 12 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 12 2) 8 8 512=true := by decide +kernel
end WagonLeft.R12
