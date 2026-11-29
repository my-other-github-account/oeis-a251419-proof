import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_120 : rect (rowOK C 11 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 11 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 11 5) 136 8 512=true := by decide +kernel
theorem b5_144 : rect (rowOK C 11 5) 144 8 512=true := by decide +kernel
theorem b5_152 : rect (rowOK C 11 5) 152 8 512=true := by decide +kernel
theorem b5_160 : rect (rowOK C 11 5) 160 8 512=true := by decide +kernel
end WagonLeft.R11
