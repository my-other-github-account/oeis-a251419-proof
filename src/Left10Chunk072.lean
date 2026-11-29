import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_8 : rect (rowOK C 10 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 10 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 10 3) 24 8 512=true := by decide +kernel
theorem b3_32 : rect (rowOK C 10 3) 32 8 512=true := by decide +kernel
theorem b3_40 : rect (rowOK C 10 3) 40 8 512=true := by decide +kernel
theorem b3_48 : rect (rowOK C 10 3) 48 8 512=true := by decide +kernel
end WagonLeft.R10
