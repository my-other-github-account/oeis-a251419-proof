import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_136 : rect (rowOK C 11 4) 136 8 512=true := by decide +kernel
theorem b4_144 : rect (rowOK C 11 4) 144 8 512=true := by decide +kernel
theorem b4_152 : rect (rowOK C 11 4) 152 8 512=true := by decide +kernel
theorem b4_160 : rect (rowOK C 11 4) 160 8 512=true := by decide +kernel
theorem b4_168 : rect (rowOK C 11 4) 168 8 512=true := by decide +kernel
theorem b4_176 : rect (rowOK C 11 4) 176 8 512=true := by decide +kernel
end WagonLeft.R11
