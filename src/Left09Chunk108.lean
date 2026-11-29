import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_288 : rect (rowOK C 9 3) 288 5 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 9 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 9 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 9 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 9 4) 24 8 512=true := by decide +kernel
theorem b4_32 : rect (rowOK C 9 4) 32 8 512=true := by decide +kernel
end WagonLeft.R09
