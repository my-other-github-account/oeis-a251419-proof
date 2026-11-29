import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_112 : rect (rowOK C 13 5) 112 8 512=true := by decide +kernel
theorem b5_120 : rect (rowOK C 13 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 13 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 13 5) 136 8 512=true := by decide +kernel
theorem b5_144 : rect (rowOK C 13 5) 144 8 512=true := by decide +kernel
theorem b5_152 : rect (rowOK C 13 5) 152 8 512=true := by decide +kernel
end WagonLeft.R13
