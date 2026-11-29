import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_88 : rect (rowOK C 11 4) 88 8 512=true := by decide +kernel
theorem b4_96 : rect (rowOK C 11 4) 96 8 512=true := by decide +kernel
theorem b4_104 : rect (rowOK C 11 4) 104 8 512=true := by decide +kernel
theorem b4_112 : rect (rowOK C 11 4) 112 8 512=true := by decide +kernel
theorem b4_120 : rect (rowOK C 11 4) 120 8 512=true := by decide +kernel
theorem b4_128 : rect (rowOK C 11 4) 128 8 512=true := by decide +kernel
end WagonLeft.R11
