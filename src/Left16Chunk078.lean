import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_88 : rect (rowOK C 16 3) 88 8 512=true := by decide +kernel
theorem b3_96 : rect (rowOK C 16 3) 96 8 512=true := by decide +kernel
theorem b3_104 : rect (rowOK C 16 3) 104 8 512=true := by decide +kernel
theorem b3_112 : rect (rowOK C 16 3) 112 8 512=true := by decide +kernel
theorem b3_120 : rect (rowOK C 16 3) 120 8 512=true := by decide +kernel
theorem b3_128 : rect (rowOK C 16 3) 128 8 512=true := by decide +kernel
end WagonLeft.R16
