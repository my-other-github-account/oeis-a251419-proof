import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_136 : rect (rowOK C 13 1) 136 8 512=true := by decide +kernel
theorem b1_144 : rect (rowOK C 13 1) 144 8 512=true := by decide +kernel
theorem b1_152 : rect (rowOK C 13 1) 152 8 512=true := by decide +kernel
theorem b1_160 : rect (rowOK C 13 1) 160 8 512=true := by decide +kernel
theorem b1_168 : rect (rowOK C 13 1) 168 8 512=true := by decide +kernel
theorem b1_176 : rect (rowOK C 13 1) 176 8 512=true := by decide +kernel
end WagonLeft.R13
