import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_96 : rect (rowOK C 10 5) 96 8 512=true := by decide +kernel
theorem b5_104 : rect (rowOK C 10 5) 104 8 512=true := by decide +kernel
theorem b5_112 : rect (rowOK C 10 5) 112 8 512=true := by decide +kernel
theorem b5_120 : rect (rowOK C 10 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 10 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 10 5) 136 8 512=true := by decide +kernel
end WagonLeft.R10
