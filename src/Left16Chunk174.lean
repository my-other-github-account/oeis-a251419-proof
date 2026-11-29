import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_104 : rect (rowOK C 16 5) 104 8 512=true := by decide +kernel
theorem b5_112 : rect (rowOK C 16 5) 112 8 512=true := by decide +kernel
theorem b5_120 : rect (rowOK C 16 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 16 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 16 5) 136 8 512=true := by decide +kernel
theorem b5_144 : rect (rowOK C 16 5) 144 8 512=true := by decide +kernel
end WagonLeft.R16
