import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_104 : rect (rowOK C 7 5) 104 8 512=true := by decide +kernel
theorem b5_112 : rect (rowOK C 7 5) 112 8 512=true := by decide +kernel
theorem b5_120 : rect (rowOK C 7 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 7 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 7 5) 136 8 512=true := by decide +kernel
theorem b5_144 : rect (rowOK C 7 5) 144 3 512=true := by decide +kernel
end WagonLeft.R07
