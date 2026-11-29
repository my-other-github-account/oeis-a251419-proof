import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_104 : rect (rowOK C 7 1) 104 8 512=true := by decide +kernel
theorem b1_112 : rect (rowOK C 7 1) 112 8 512=true := by decide +kernel
theorem b1_120 : rect (rowOK C 7 1) 120 8 512=true := by decide +kernel
theorem b1_128 : rect (rowOK C 7 1) 128 8 512=true := by decide +kernel
theorem b1_136 : rect (rowOK C 7 1) 136 8 512=true := by decide +kernel
theorem b1_144 : rect (rowOK C 7 1) 144 8 512=true := by decide +kernel
end WagonLeft.R07
