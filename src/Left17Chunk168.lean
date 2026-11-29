import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_88 : rect (rowOK C 17 5) 88 8 512=true := by decide +kernel
theorem b5_96 : rect (rowOK C 17 5) 96 8 512=true := by decide +kernel
theorem b5_104 : rect (rowOK C 17 5) 104 8 512=true := by decide +kernel
theorem b5_112 : rect (rowOK C 17 5) 112 8 512=true := by decide +kernel
theorem b5_120 : rect (rowOK C 17 5) 120 8 512=true := by decide +kernel
theorem b5_128 : rect (rowOK C 17 5) 128 8 512=true := by decide +kernel
end WagonLeft.R17
